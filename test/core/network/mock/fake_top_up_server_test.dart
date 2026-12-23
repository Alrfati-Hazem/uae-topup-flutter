import 'package:flutter_test/flutter_test.dart';
import 'package:uae_topup/core/errors/top_up_errors.dart';
import 'package:uae_topup/core/network/mock/fake_top_up_server.dart';

void main() {
  late DateTime now;
  late FakeTopUpServer server;
  late String token;
  var keyCounter = 0;

  MockResponse signInResponse(
    String phoneNumber, {
    String password = FakeTopUpServer.demoPassword,
  }) => server.handle(
    MockRequest(
      method: 'POST',
      path: '/auth/login',
      body: {'phone_number': phoneNumber, 'password': password},
    ),
  );

  String signIn(String phoneNumber) =>
      signInResponse(phoneNumber).body['data']['access_token'] as String;

  Map<String, dynamic> authorized([Map<String, dynamic> headers = const {}]) =>
      {'Authorization': 'Bearer $token', ...headers};

  MockResponse get(String path, {Map<String, dynamic> query = const {}}) =>
      server.handle(
        MockRequest(
          method: 'GET',
          path: path,
          query: query,
          headers: authorized(),
        ),
      );

  MockResponse post(
    String path,
    Map<String, dynamic> body, {
    Map<String, dynamic> headers = const {},
  }) => server.handle(
    MockRequest(
      method: 'POST',
      path: path,
      body: body,
      headers: authorized(headers),
    ),
  );

  MockResponse delete(String path) => server.handle(
    MockRequest(method: 'DELETE', path: path, headers: authorized()),
  );

  String addBeneficiary(String nickname, String phone) =>
      post('/beneficiaries', {
            'nickname': nickname,
            'phone_number': phone,
          }).body['data']['id']
          as String;

  MockResponse topUp(String beneficiaryId, num amount, {String? key}) => post(
    '/top-ups',
    {'beneficiary_id': beneficiaryId, 'amount': amount},
    headers: {'Idempotency-Key': key ?? 'key-${keyCounter++}'},
  );

  String? errorCode(MockResponse response) =>
      (response.body['errors'] as List?)?.first['code'] as String?;

  num balance() => get('/me').body['data']['balance'] as num;

  setUp(() {
    now = DateTime(2026, 12, 15, 10);
    server = FakeTopUpServer(clock: () => now, seed: false)
      ..setBalanceFils(FakeTopUpServer.testUserId, 5000 * 100);
    token = signIn(FakeTopUpServer.testUserPhone);
  });

  group('sign in', () {
    setUp(() => server.reset());

    test('returns a token and the user for the demo password', () {
      final response = signInResponse(FakeTopUpServer.verifiedDemoPhone);

      expect(response.statusCode, 200);
      final data = response.body['data'] as Map<String, dynamic>;
      expect(data['access_token'], isA<String>());
      expect(data['token_type'], 'Bearer');
      expect(data['user']['name'], 'Yazan Khalid');
      expect(data['user']['is_verified'], isTrue);
    });

    test('rejects a wrong password or an unknown number', () {
      expect(
        errorCode(
          signInResponse(FakeTopUpServer.verifiedDemoPhone, password: 'nope'),
        ),
        TopUpErrorCodes.invalidCredentials,
      );
      final unknown = signInResponse('+971509990000');
      expect(unknown.statusCode, 401);
      expect(errorCode(unknown), TopUpErrorCodes.invalidCredentials);
    });

    test('every other request needs a valid token', () {
      final missing = server.handle(
        const MockRequest(method: 'GET', path: '/me'),
      );
      final forged = server.handle(
        const MockRequest(
          method: 'GET',
          path: '/me',
          headers: {'Authorization': 'Bearer mock-token.usr_404.1'},
        ),
      );

      expect(missing.statusCode, 401);
      expect(errorCode(missing), TopUpErrorCodes.unauthorized);
      expect(errorCode(forged), TopUpErrorCodes.unauthorized);
    });

    test('each user sees only their own account', () {
      token = signIn(FakeTopUpServer.unverifiedDemoPhone);
      final hazemNames = (get('/beneficiaries').body['data'] as List).map(
        (b) => b['nickname'],
      );
      expect(get('/me').body['data']['is_verified'], isFalse);

      token = signIn(FakeTopUpServer.verifiedDemoPhone);
      final yazanNames = (get('/beneficiaries').body['data'] as List).map(
        (b) => b['nickname'],
      );
      expect(get('/me').body['data']['is_verified'], isTrue);

      expect(hazemNames, containsAll(['Mom', 'Office line', 'Sara']));
      expect(yazanNames, containsAll(['Dad', 'Nanny', 'Work phone']));
      expect(yazanNames, isNot(contains('Mom')));
    });

    test('a token still works after the server restarts', () {
      token = signIn(FakeTopUpServer.verifiedDemoPhone);
      server = FakeTopUpServer(clock: () => now);

      expect(get('/me').body['data']['name'], 'Yazan Khalid');
    });

    test('seeded demo: Dad is AED 900 into his AED 1,000 verified limit', () {
      token = signIn(FakeTopUpServer.verifiedDemoPhone);
      final beneficiaries = get('/beneficiaries').body['data'] as List;
      final dad = beneficiaries.firstWhere((b) => b['nickname'] == 'Dad');
      expect(dad['monthly_top_up_amount'], 900);
    });
  });

  test('charges amount + AED 3 fee', () {
    final id = addBeneficiary('Mom', '+971501234567');
    final response = topUp(id, 50);

    expect(response.statusCode, 201);
    expect(response.body['data']['transaction']['total'], 53);
    expect(balance(), 5000 - 53);
  });

  test('rejects amounts that are not an option', () {
    final id = addBeneficiary('Mom', '+971501234567');
    expect(errorCode(topUp(id, 15)), TopUpErrorCodes.invalidAmount);
  });

  test('rejects when the balance does not cover amount + fee', () {
    server.setBalanceFils(FakeTopUpServer.testUserId, 50 * 100);
    final id = addBeneficiary('Mom', '+971501234567');

    expect(errorCode(topUp(id, 50)), TopUpErrorCodes.insufficientBalance);
    expect(balance(), 50, reason: 'nothing is charged on rejection');
  });

  test('unverified: AED 500 per beneficiary per month', () {
    final id = addBeneficiary('Mom', '+971501234567');
    for (var i = 0; i < 5; i++) {
      expect(topUp(id, 100).statusCode, 201);
    }
    expect(
      errorCode(topUp(id, 5)),
      TopUpErrorCodes.beneficiaryMonthlyLimitExceeded,
    );
  });

  test('verified: AED 1,000 per beneficiary per month', () {
    server.setUserVerified(FakeTopUpServer.testUserId, true);
    final id = addBeneficiary('Mom', '+971501234567');
    for (var i = 0; i < 10; i++) {
      expect(topUp(id, 100).statusCode, 201);
    }
    expect(
      errorCode(topUp(id, 5)),
      TopUpErrorCodes.beneficiaryMonthlyLimitExceeded,
    );
  });

  test('AED 3,000 per month across all beneficiaries', () {
    server.setUserVerified(FakeTopUpServer.testUserId, true);
    final ids = [
      addBeneficiary('A', '+971501111111'),
      addBeneficiary('B', '+971502222222'),
      addBeneficiary('C', '+971503333333'),
    ];
    for (final id in ids) {
      for (var i = 0; i < 10; i++) {
        expect(topUp(id, 100).statusCode, 201);
      }
    }
    final fourth = addBeneficiary('D', '+971504444444');
    expect(errorCode(topUp(fourth, 5)), TopUpErrorCodes.monthlyLimitExceeded);
  });

  test('limits reset on the first day of the next calendar month', () {
    final id = addBeneficiary('Mom', '+971501234567');
    for (var i = 0; i < 5; i++) {
      topUp(id, 100);
    }
    expect(topUp(id, 5).statusCode, 422);

    now = DateTime(2027, 1, 1, 0, 1);
    expect(topUp(id, 5).statusCode, 201);
    expect(get('/me').body['data']['monthly_top_up_total'], 5);
  });

  test('removing and re-adding a number does not reset its limit', () {
    final id = addBeneficiary('Mom', '+971501234567');
    for (var i = 0; i < 5; i++) {
      topUp(id, 100);
    }
    delete('/beneficiaries/$id');
    final readded = addBeneficiary('Mom again', '+971501234567');

    expect(
      errorCode(topUp(readded, 5)),
      TopUpErrorCodes.beneficiaryMonthlyLimitExceeded,
    );
  });

  test('max 5 active beneficiaries; removed ones free a slot', () {
    final ids = [
      for (var i = 1; i <= 5; i++) addBeneficiary('B$i', '+97150000000$i'),
    ];
    final sixth = post('/beneficiaries', {
      'nickname': 'Sixth',
      'phone_number': '+971509999999',
    });
    expect(errorCode(sixth), TopUpErrorCodes.beneficiaryLimitReached);

    delete('/beneficiaries/${ids.first}');
    expect(
      post('/beneficiaries', {
        'nickname': 'Sixth',
        'phone_number': '+971509999999',
      }).statusCode,
      201,
    );
    expect((get('/beneficiaries').body['data'] as List).length, 5);
  });

  test('validates nickname length and phone number', () {
    expect(
      errorCode(
        post('/beneficiaries', {
          'nickname': 'a' * 21,
          'phone_number': '+971501234567',
        }),
      ),
      TopUpErrorCodes.invalidNickname,
    );
    expect(
      errorCode(
        post('/beneficiaries', {
          'nickname': 'Mom',
          'phone_number': '+971431234567',
        }),
      ),
      TopUpErrorCodes.invalidPhoneNumber,
    );
  });

  test('rejects a duplicate active number', () {
    addBeneficiary('Mom', '+971501234567');
    expect(
      errorCode(
        post('/beneficiaries', {
          'nickname': 'Mum',
          'phone_number': '+971501234567',
        }),
      ),
      TopUpErrorCodes.duplicateBeneficiary,
    );
  });

  test('replaying an Idempotency-Key never charges twice', () {
    final id = addBeneficiary('Mom', '+971501234567');
    final first = topUp(id, 50, key: 'same-key');
    final replay = topUp(id, 50, key: 'same-key');

    expect(replay.body, first.body);
    expect(balance(), 5000 - 53);
    expect(get('/transactions').body['total_count'], 1);
  });

  test('paginates transactions newest first', () {
    server.reset();
    token = signIn(FakeTopUpServer.unverifiedDemoPhone);
    final page1 = get('/transactions', query: {'page': 1, 'limit': 20});
    final page2 = get('/transactions', query: {'page': 2, 'limit': 20});

    final items1 = page1.body['data'] as List;
    final items2 = page2.body['data'] as List;
    expect(items1, hasLength(20));
    expect(page1.body['total_count'], greaterThan(100));
    final lastOfPage1 = DateTime.parse(items1.last['created_at'] as String);
    final firstOfPage2 = DateTime.parse(items2.first['created_at'] as String);
    expect(lastOfPage1.isAfter(firstOfPage2), isTrue);
  });

  test('seeded demo: Mom is AED 450 into her AED 500 unverified limit', () {
    server.reset();
    token = signIn(FakeTopUpServer.unverifiedDemoPhone);
    final beneficiaries = get('/beneficiaries').body['data'] as List;
    final mom = beneficiaries.firstWhere((b) => b['nickname'] == 'Mom');
    expect(mom['monthly_top_up_amount'], 450);
    expect(get('/me').body['data']['is_verified'], isFalse);
  });

  test('unknown routes answer 404', () {
    expect(get('/nope').statusCode, 404);
  });
}
