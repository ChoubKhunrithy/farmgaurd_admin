/// Base URL comes from --dart-define so nothing sensitive is bundled in the web build.
class ApiConfig {
  static const String baseUrl = String.fromEnvironment('API_BASE_URL', defaultValue: 'http://localhost:8000');
  static const String apiPrefix = '/api/v1';
  static String get v1 => '$baseUrl$apiPrefix';
}
