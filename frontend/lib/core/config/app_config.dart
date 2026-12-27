// lib/core/config/app_config.dart
class AppConfig {
  static const String env = String.fromEnvironment('ENV', defaultValue: 'dev');

  static String get baseUrl {
    switch (env) {
      case 'prod':
        return 'https://api.shecrochets.com'; // Future deployed URL
      case 'dev':
      default:
        return 'http://localhost:8000/';
    }
  }
}