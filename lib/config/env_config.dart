class EnvConfig {
  static String apiBaseUrl = const String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:3000',
  );
  static const String apiPrefix = '/api/v1/';
  static const String appName = 'SurtiTelas';
  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;
}
