class AppConfig {
  // TODO: set ONLY ONE of these true
  static const bool runningOnEmulator = false;

  // put your PC's IP here if running on a real device
  static const String pcLanIp = "192.168.1.4"; // <-- change me

  static String get apiBase =>
      runningOnEmulator ? "http://192.168.1.4:5000" : "http://$pcLanIp:5000";
}
