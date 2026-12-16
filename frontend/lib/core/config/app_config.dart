// lib/core/config/app_config.dart
class AppConfig {
  static const String env = String.fromEnvironment('ENV', defaultValue: 'dev');

  static String get baseUrl {
    switch (env) {
      case 'prod':
        return 'https://api.shecrochets.com'; // Future deployed URL
      case 'dev':
      default:
        // Android Emulator uses 10.0.2.2 to reach your PC's localhost:8000
        // If testing on a physical phone via USB/Wi-Fi, swap to your PC's local IP (e.g. 192.168.1.x:8000)
        return 'http://10.0.2.2:8000';
    }
  }
}