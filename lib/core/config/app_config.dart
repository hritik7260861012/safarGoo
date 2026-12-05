/// Static application configuration.
///
/// Phase 1 intentionally ships without a backend. These flags make that
/// explicit so the UI never pretends a live service is connected.
abstract final class AppConfig {
  static const String appName = 'SAFARGOO';
  static const String version = '1.0.0';
  static const String phase = 'Phase 1';

  static const bool backendConnected = false;
  static const bool authenticationConnected = false;
  static const bool inventoryConnected = false;
  static const bool paymentsConnected = false;
  static const bool mapsConnected = false;
  static const bool notificationsConnected = false;

  /// No support contact details are invented in Phase 1.
  static const String? supportEmail = null;
  static const String? supportPhone = null;

  static const bool isPreview = true;
}
