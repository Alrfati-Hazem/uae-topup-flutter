import 'dart:math';

import 'package:characters/characters.dart';

import '../../errors/top_up_errors.dart';
import '../api_constants.dart';

class MockRequest {
  final String method;
  final String path;
  final Map<String, dynamic> query;
  final Object? body;
  final Map<String, dynamic> headers;

  const MockRequest({
    required this.method,
    required this.path,
    this.query = const {},
    this.body,
    this.headers = const {},
  });
}

class MockResponse {
  final int statusCode;
  final Map<String, dynamic> body;

  const MockResponse(this.statusCode, this.body);

  bool get isSuccessful => statusCode >= 200 && statusCode < 300;

  factory MockResponse.error(int statusCode, String code, String message) =>
      MockResponse(statusCode, {
        'errors': [
          {'code': code, 'message': message},
        ],
      });
}

class FakeTopUpServer {
  FakeTopUpServer({DateTime Function()? clock, bool seed = true})
    : _clock = clock ?? DateTime.now {
    reset(seed: seed);
  }

  final DateTime Function() _clock;

  static const List<int> topUpOptionsAed = [5, 10, 20, 30, 50, 75, 100];
  static const int serviceFeeFils = 300;
  static const int unverifiedBeneficiaryLimitFils = 500 * 100;
  static const int verifiedBeneficiaryLimitFils = 1000 * 100;
  static const int monthlyLimitFils = 3000 * 100;
  static const int maxActiveBeneficiaries = 5;
  static const int nicknameMaxLength = 20;
  static final RegExp _uaeMobile = RegExp(r'^\+9715[02-68]\d{7}$');

  static const String demoPassword = 'demo1234';
  static const String unverifiedDemoUserId = 'usr_1';
  static const String unverifiedDemoPhone = '+971501112233';
  static const String verifiedDemoUserId = 'usr_2';
  static const String verifiedDemoPhone = '+971504445566';
  static const String testUserId = 'usr_test';
  static const String testUserPhone = '+971500000001';
  static const String _tokenPrefix = 'mock-token';

  final Map<String, _Account> _accounts = {};
  late _Account _current;
  int _sequence = 0;
  int _tokenSequence = 0;

  _UserRecord get _user => _current.user;
  List<_BeneficiaryRecord> get _beneficiaries => _current.beneficiaries;
  List<_TransactionRecord> get _transactions => _current.transactions;
  Map<String, MockResponse> get _idempotentResponses =>
      _current.idempotentResponses;

  MockResponse handle(MockRequest request) {
    final method = request.method.toUpperCase();
    final path = request.path;

    if (method == 'POST' && path == ApiEndpoints.login) {
      return _login(_bodyOf(request));
    }

    final account = _authenticate(request);
    if (account == null) {
      return MockResponse.error(
        401,
        TopUpErrorCodes.unauthorized,
        'Sign in to continue.',
      );
    }
    _current = account;

    if (method == 'GET' && path == ApiEndpoints.me) return _getMe();
    if (path == ApiEndpoints.beneficiaries) {
      if (method == 'GET') return _getBeneficiaries();
      if (method == 'POST') return _addBeneficiary(_bodyOf(request));
    }
    final beneficiaryMatch = RegExp(
      r'^/beneficiaries/([^/]+)$',
    ).firstMatch(path);
    if (method == 'DELETE' && beneficiaryMatch != null) {
      return _removeBeneficiary(beneficiaryMatch.group(1)!);
    }
    if (method == 'GET' && path == ApiEndpoints.topUpOptions) {
      return _getTopUpOptions();
    }
    if (method == 'POST' && path == ApiEndpoints.topUps) {
      return _topUp(request);
    }
    if (method == 'GET' && path == ApiEndpoints.transactions) {
      return _getTransactions(request.query);
    }

    return MockResponse.error(404, 'NOT_FOUND', 'No route for $method $path');
  }

  MockResponse _login(Map<String, dynamic> body) {
    final phoneNumber = (body['phone_number'] as String? ?? '').trim();
    final password = body['password'] as String? ?? '';
    final account = _accounts.values
        .where((a) => a.phoneNumber == phoneNumber && a.password == password)
        .firstOrNull;
    if (account == null) {
      return MockResponse.error(
        401,
        TopUpErrorCodes.invalidCredentials,
        'Incorrect mobile number or password.',
      );
    }

    _current = account;
    final nonce = '${_clock().microsecondsSinceEpoch}${++_tokenSequence}';
    return MockResponse(200, {
      'data': {
        'access_token': '$_tokenPrefix.${account.user.id}.$nonce',
        'token_type': 'Bearer',
        'user': _userJson(),
      },
    });
  }

  _Account? _authenticate(MockRequest request) {
    final header = _headerOf(request, 'Authorization') ?? '';
    if (!header.startsWith('Bearer ')) return null;
    final parts = header.substring('Bearer '.length).split('.');
    if (parts.length != 3 || parts.first != _tokenPrefix) return null;
    return _accounts[parts[1]];
  }

  MockResponse _getMe() => MockResponse(200, {'data': _userJson()});

  MockResponse _getBeneficiaries() => MockResponse(200, {
    'data': _activeBeneficiaries.map(_beneficiaryJson).toList(),
  });

  MockResponse _addBeneficiary(Map<String, dynamic> body) {
    final nickname = (body['nickname'] as String? ?? '').trim();
    final phoneNumber = (body['phone_number'] as String? ?? '').trim();

    if (nickname.isEmpty || nickname.characters.length > nicknameMaxLength) {
      return MockResponse.error(
        422,
        TopUpErrorCodes.invalidNickname,
        'Nickname must be 1 to $nicknameMaxLength characters.',
      );
    }
    if (!_uaeMobile.hasMatch(phoneNumber)) {
      return MockResponse.error(
        422,
        TopUpErrorCodes.invalidPhoneNumber,
        'Phone number must be a UAE mobile number.',
      );
    }
    if (_activeBeneficiaries.length >= maxActiveBeneficiaries) {
      return MockResponse.error(
        422,
        TopUpErrorCodes.beneficiaryLimitReached,
        'You can have up to $maxActiveBeneficiaries active beneficiaries.',
      );
    }
    if (_activeBeneficiaries.any((b) => b.phoneNumber == phoneNumber)) {
      return MockResponse.error(
        409,
        TopUpErrorCodes.duplicateBeneficiary,
        'This number is already a beneficiary.',
      );
    }

    final beneficiary = _BeneficiaryRecord(
      id: 'ben_${_nextId()}',
      nickname: nickname,
      phoneNumber: phoneNumber,
      createdAt: _clock(),
    );
    _beneficiaries.add(beneficiary);
    return MockResponse(201, {'data': _beneficiaryJson(beneficiary)});
  }

  MockResponse _removeBeneficiary(String id) {
    final beneficiary = _findActiveBeneficiary(id);
    if (beneficiary == null) {
      return MockResponse.error(
        404,
        TopUpErrorCodes.beneficiaryNotFound,
        'Beneficiary not found.',
      );
    }
    beneficiary.isActive = false;
    return MockResponse(200, {'data': _beneficiaryJson(beneficiary)});
  }

  MockResponse _getTopUpOptions() => const MockResponse(200, {
    'data': {'amounts': topUpOptionsAed, 'currency': 'AED'},
  });

  MockResponse _topUp(MockRequest request) {
    final idempotencyKey = _headerOf(request, ApiHeaders.idempotencyKey);
    if (idempotencyKey != null) {
      final previous = _idempotentResponses[idempotencyKey];
      if (previous != null) return previous;
    }

    final response = _processTopUp(_bodyOf(request));
    if (idempotencyKey != null && response.isSuccessful) {
      _idempotentResponses[idempotencyKey] = response;
    }
    return response;
  }

  MockResponse _processTopUp(Map<String, dynamic> body) {
    final beneficiaryId = body['beneficiary_id'] as String?;
    final amountAed = body['amount'];

    final beneficiary = beneficiaryId == null
        ? null
        : _beneficiaries.where((b) => b.id == beneficiaryId).firstOrNull;
    if (beneficiary == null) {
      return MockResponse.error(
        404,
        TopUpErrorCodes.beneficiaryNotFound,
        'Beneficiary not found.',
      );
    }
    if (!beneficiary.isActive) {
      return MockResponse.error(
        422,
        TopUpErrorCodes.beneficiaryInactive,
        'Beneficiary is no longer active.',
      );
    }
    if (amountAed is! num || !topUpOptionsAed.contains(amountAed)) {
      return MockResponse.error(
        422,
        TopUpErrorCodes.invalidAmount,
        'Amount must be one of the available top-up options.',
      );
    }

    final amountFils = (amountAed * 100).round();
    final beneficiaryLimit = _user.isVerified
        ? verifiedBeneficiaryLimitFils
        : unverifiedBeneficiaryLimitFils;
    if (_monthlyTotalForPhone(beneficiary.phoneNumber) + amountFils >
        beneficiaryLimit) {
      return MockResponse.error(
        422,
        TopUpErrorCodes.beneficiaryMonthlyLimitExceeded,
        'Monthly limit for this beneficiary exceeded.',
      );
    }
    if (_monthlyTotal() + amountFils > monthlyLimitFils) {
      return MockResponse.error(
        422,
        TopUpErrorCodes.monthlyLimitExceeded,
        'Monthly top-up limit exceeded.',
      );
    }
    final totalFils = amountFils + serviceFeeFils;
    if (totalFils > _user.balanceFils) {
      return MockResponse.error(
        422,
        TopUpErrorCodes.insufficientBalance,
        'Insufficient balance.',
      );
    }

    _user.balanceFils -= totalFils;
    final transaction = _TransactionRecord(
      id: 'txn_${_nextId()}',
      beneficiaryId: beneficiary.id,
      beneficiaryNickname: beneficiary.nickname,
      phoneNumber: beneficiary.phoneNumber,
      amountFils: amountFils,
      feeFils: serviceFeeFils,
      createdAt: _clock(),
    );
    _transactions.add(transaction);

    return MockResponse(201, {
      'data': {
        'transaction': _transactionJson(transaction),
        'user': _userJson(),
        'beneficiary': _beneficiaryJson(beneficiary),
      },
    });
  }

  MockResponse _getTransactions(Map<String, dynamic> query) {
    final page = max(1, int.tryParse('${query['page'] ?? 1}') ?? 1);
    final limit = (int.tryParse('${query['limit'] ?? 20}') ?? 20).clamp(1, 100);

    final sorted = [..._transactions]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    final pageItems = sorted.skip((page - 1) * limit).take(limit);

    return MockResponse(200, {
      'data': pageItems.map(_transactionJson).toList(),
      'total_count': sorted.length,
    });
  }

  void setUserVerified(String userId, bool isVerified) =>
      _accounts[userId]?.user.isVerified = isVerified;

  void addBalance(String userId, int aed) =>
      _accounts[userId]?.user.balanceFils += aed * 100;

  void setBalanceFils(String userId, int fils) =>
      _accounts[userId]?.user.balanceFils = fils;

  void reset({bool seed = true}) {
    _accounts.clear();
    _sequence = 0;
    if (seed) {
      seedDemoData();
    } else {
      _addAccount(
        _UserRecord(
          id: testUserId,
          name: 'Test User',
          balanceFils: 0,
          isVerified: false,
        ),
        phoneNumber: testUserPhone,
      );
    }
  }

  _Account _addAccount(_UserRecord user, {required String phoneNumber}) {
    final account = _Account(
      user: user,
      phoneNumber: phoneNumber,
      password: demoPassword,
    );
    _accounts[user.id] = account;
    _current = account;
    return account;
  }

  void seedDemoData() {
    _seedUnverifiedUser();
    _seedVerifiedUser();
  }

  void _seedUnverifiedUser() {
    final now = _clock();
    final monthStart = DateTime(now.year, now.month);
    final random = Random(7);

    _addAccount(
      _UserRecord(
        id: unverifiedDemoUserId,
        name: 'Hazem Yousef',
        balanceFils: 1250 * 100 + 50,
        isVerified: false,
      ),
      phoneNumber: unverifiedDemoPhone,
    );

    final mom = _seedBeneficiary('Mom', '+971501234567', now, 160);
    final office = _seedBeneficiary('Office line', '+971559876543', now, 120);
    final sara = _seedBeneficiary('Sara', '+971522223344', now, 45);
    final oldNumber = _seedBeneficiary('Old number', '+971565550000', now, 200)
      ..isActive = false;
    final all = [mom, office, sara, oldNumber];

    for (var monthsAgo = 6; monthsAgo >= 1; monthsAgo--) {
      final start = DateTime(now.year, now.month - monthsAgo);
      final end = DateTime(now.year, now.month - monthsAgo + 1);
      for (var i = 0; i < 25; i++) {
        final beneficiary = all[random.nextInt(all.length)];
        final amount = topUpOptionsAed[random.nextInt(topUpOptionsAed.length)];
        _seedTransaction(
          beneficiary,
          amount,
          _randomBetween(random, start, end),
        );
      }
    }

    final elapsed = now.difference(monthStart);
    DateTime earlierThisMonth(double fraction) =>
        monthStart.add(elapsed * fraction);
    for (final amount in [100, 100, 100, 100, 50]) {
      _seedTransaction(mom, amount, earlierThisMonth(random.nextDouble()));
    }
    _seedTransaction(office, 50, earlierThisMonth(random.nextDouble()));
    _seedTransaction(office, 50, earlierThisMonth(random.nextDouble()));
  }

  void _seedVerifiedUser() {
    final now = _clock();
    final monthStart = DateTime(now.year, now.month);
    final random = Random(11);

    _addAccount(
      _UserRecord(
        id: verifiedDemoUserId,
        name: 'Yazan Khalid',
        balanceFils: 3420 * 100 + 25,
        isVerified: true,
      ),
      phoneNumber: verifiedDemoPhone,
    );

    final dad = _seedBeneficiary('Dad', '+971502345678', now, 300);
    final nanny = _seedBeneficiary('Nanny', '+971555551234', now, 90);
    final workPhone = _seedBeneficiary('Work phone', '+971586667788', now, 60);
    final all = [dad, nanny, workPhone];

    for (var monthsAgo = 6; monthsAgo >= 1; monthsAgo--) {
      final start = DateTime(now.year, now.month - monthsAgo);
      final end = DateTime(now.year, now.month - monthsAgo + 1);
      for (var i = 0; i < 20; i++) {
        final beneficiary = all[random.nextInt(all.length)];
        final amount = topUpOptionsAed[random.nextInt(topUpOptionsAed.length)];
        _seedTransaction(
          beneficiary,
          amount,
          _randomBetween(random, start, end),
        );
      }
    }

    final elapsed = now.difference(monthStart);
    DateTime earlierThisMonth(double fraction) =>
        monthStart.add(elapsed * fraction);
    for (var i = 0; i < 9; i++) {
      _seedTransaction(dad, 100, earlierThisMonth(random.nextDouble()));
    }
    _seedTransaction(nanny, 75, earlierThisMonth(random.nextDouble()));
    _seedTransaction(nanny, 50, earlierThisMonth(random.nextDouble()));
  }

  _BeneficiaryRecord _seedBeneficiary(
    String nickname,
    String phoneNumber,
    DateTime now,
    int daysAgo,
  ) {
    final beneficiary = _BeneficiaryRecord(
      id: 'ben_${_nextId()}',
      nickname: nickname,
      phoneNumber: phoneNumber,
      createdAt: now.subtract(Duration(days: daysAgo)),
    );
    _beneficiaries.add(beneficiary);
    return beneficiary;
  }

  void _seedTransaction(
    _BeneficiaryRecord beneficiary,
    int amountAed,
    DateTime createdAt,
  ) {
    _transactions.add(
      _TransactionRecord(
        id: 'txn_${_nextId()}',
        beneficiaryId: beneficiary.id,
        beneficiaryNickname: beneficiary.nickname,
        phoneNumber: beneficiary.phoneNumber,
        amountFils: amountAed * 100,
        feeFils: serviceFeeFils,
        createdAt: createdAt,
      ),
    );
  }

  DateTime _randomBetween(Random random, DateTime start, DateTime end) {
    final span = end.difference(start).inMinutes;
    return start.add(Duration(minutes: random.nextInt(max(span, 1))));
  }

  List<_BeneficiaryRecord> get _activeBeneficiaries =>
      _beneficiaries.where((b) => b.isActive).toList();

  _BeneficiaryRecord? _findActiveBeneficiary(String id) =>
      _beneficiaries.where((b) => b.id == id && b.isActive).firstOrNull;

  bool _isInCurrentMonth(DateTime date) {
    final now = _clock();
    return date.year == now.year && date.month == now.month;
  }

  Iterable<_TransactionRecord> get _currentMonthTransactions =>
      _transactions.where((t) => _isInCurrentMonth(t.createdAt));

  int _monthlyTotalForPhone(String phoneNumber) => _currentMonthTransactions
      .where((t) => t.phoneNumber == phoneNumber)
      .fold(0, (sum, t) => sum + t.amountFils);

  int _monthlyTotal() =>
      _currentMonthTransactions.fold(0, (sum, t) => sum + t.amountFils);

  String _nextId() => (++_sequence).toString().padLeft(6, '0');

  static double _aed(int fils) => fils / 100;

  Map<String, dynamic> _bodyOf(MockRequest request) {
    final body = request.body;
    return body is Map<String, dynamic> ? body : const {};
  }

  String? _headerOf(MockRequest request, String name) {
    for (final entry in request.headers.entries) {
      if (entry.key.toLowerCase() == name.toLowerCase()) {
        return entry.value?.toString();
      }
    }
    return null;
  }

  Map<String, dynamic> _userJson() => {
    'id': _user.id,
    'name': _user.name,
    'balance': _aed(_user.balanceFils),
    'currency': 'AED',
    'is_verified': _user.isVerified,
    'monthly_top_up_total': _aed(_monthlyTotal()),
  };

  Map<String, dynamic> _beneficiaryJson(_BeneficiaryRecord b) => {
    'id': b.id,
    'nickname': b.nickname,
    'phone_number': b.phoneNumber,
    'is_active': b.isActive,
    'monthly_top_up_amount': _aed(_monthlyTotalForPhone(b.phoneNumber)),
    'created_at': b.createdAt.toUtc().toIso8601String(),
  };

  Map<String, dynamic> _transactionJson(_TransactionRecord t) => {
    'id': t.id,
    'beneficiary_id': t.beneficiaryId,
    'beneficiary_nickname': t.beneficiaryNickname,
    'phone_number': t.phoneNumber,
    'amount': _aed(t.amountFils),
    'fee': _aed(t.feeFils),
    'total': _aed(t.amountFils + t.feeFils),
    'status': 'success',
    'created_at': t.createdAt.toUtc().toIso8601String(),
  };
}

class _Account {
  _UserRecord user;
  final String phoneNumber;
  final String password;
  final List<_BeneficiaryRecord> beneficiaries = [];
  final List<_TransactionRecord> transactions = [];
  final Map<String, MockResponse> idempotentResponses = {};

  _Account({
    required this.user,
    required this.phoneNumber,
    required this.password,
  });
}

class _UserRecord {
  final String id;
  final String name;
  int balanceFils;
  bool isVerified;

  _UserRecord({
    required this.id,
    required this.name,
    required this.balanceFils,
    required this.isVerified,
  });
}

class _BeneficiaryRecord {
  final String id;
  final String nickname;
  final String phoneNumber;
  final DateTime createdAt;
  bool isActive = true;

  _BeneficiaryRecord({
    required this.id,
    required this.nickname,
    required this.phoneNumber,
    required this.createdAt,
  });
}

class _TransactionRecord {
  final String id;
  final String beneficiaryId;
  final String beneficiaryNickname;
  final String phoneNumber;
  final int amountFils;
  final int feeFils;
  final DateTime createdAt;

  const _TransactionRecord({
    required this.id,
    required this.beneficiaryId,
    required this.beneficiaryNickname,
    required this.phoneNumber,
    required this.amountFils,
    required this.feeFils,
    required this.createdAt,
  });
}
