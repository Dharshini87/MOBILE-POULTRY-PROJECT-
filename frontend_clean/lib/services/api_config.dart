// lib/services/api_config.dart
import 'dart:io';

class ApiConfig {
  // If you test on a physical device, replace this with your PC LAN IP e.g. http://192.168.1.5:5000
  static const String _lanBase = 'http://192.168.1.3:5000';

  static String baseUrl() {
    if (Platform.isAndroid) {
      // Android emulator -> host machine is 10.0.2.2
      return 'http://10.0.2.2:5000';
    } else if (Platform.isIOS) {
      // iOS simulator can use localhost
      return 'http://localhost:5000';
    }
    // fallback for desktop or physical devices (replace _lanBase when testing on phone)
    return _lanBase;
  }
}
