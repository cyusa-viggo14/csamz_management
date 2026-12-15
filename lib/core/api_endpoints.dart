class ApiEndpoints {
  /// Passed via:
  /// flutter run -d chrome --dart-define=API_BASE_URL=http://localhost/csamz/api
  /// or relative for SPA build: --dart-define=API_BASE_URL=/csamz/api
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost/csamz/api',
  );

  static const String users = '$baseUrl/users.php';
  static String userById(int id) => '$baseUrl/users.php?id=$id';
}