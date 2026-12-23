class ApiEndpoints {
  const ApiEndpoints._();

  static const String login = '/auth/login';
  static const String me = '/me';
  static const String beneficiaries = '/beneficiaries';
  static const String beneficiaryById = '/beneficiaries/{id}';
  static const String topUpOptions = '/top-up-options';
  static const String topUps = '/top-ups';
  static const String transactions = '/transactions';
}

class ApiHeaders {
  const ApiHeaders._();

  static const String idempotencyKey = 'Idempotency-Key';

  static const String authorization = 'Authorization';
}
