/// Company-wide configuration. Everything marked DEMO is placeholder content:
/// replace it with AXORA's real details before going live.
class AppConstants {
  AppConstants._();

  static const String companyName = 'AXORA Machinery Trading LLC';
  static const String brandShort = 'AXORA';
  static const String tagline = 'Machinery Trading LLC';

  /// WhatsApp number in international format, digits only, no "+" or spaces
  /// (e.g. 9715XXXXXXXX). Set it at build time without editing code:
  ///   flutter build web --dart-define=WHATSAPP_NUMBER=9715XXXXXXXX
  static const String whatsAppNumber = String.fromEnvironment(
    'WHATSAPP_NUMBER',
    defaultValue: '000000000000', // DEMO – replace
  );

  // DEMO contact details.
  static const String phoneDisplay = '+000 00 000 0000';
  static const String phoneDial = '+0000000000000';
  static const String email = 'info@axoramt.com';
  static const String addressLine1 = 'Warehouse 12, Industrial Area';
  static const String addressLine2 = 'City, Country (demo address)';
  static const String workingHours = 'Sat – Thu  ·  08:00 – 18:00';

  static String get fullAddress => '$addressLine1, $addressLine2';

  // DEMO social links – replace with the company's own profile URLs.
  static const String linkedInUrl = 'https://www.linkedin.com/';
  static const String facebookUrl = 'https://www.facebook.com/';
  static const String instagramUrl = 'https://www.instagram.com/';
  static const String youTubeUrl = 'https://www.youtube.com/';

  /// Currency symbol used if a product price is ever supplied.
  static const String currencySymbol = '₹';

  // Asset paths.
  static const String logoAsset = 'assets/images/logo.png';
  static const String logoMarkAsset = 'assets/images/logo_mark.png';
  static const String heroVideoAsset = 'assets/videos/hero.mp4';
  static const String heroVideoMobileAsset = 'assets/videos/hero_mobile.mp4';
  static const String heroPosterAsset = 'assets/images/hero_poster.jpg';
  static const String aboutPreviewAsset = 'assets/images/about_preview.jpg';
  static const String enquiryBackgroundAsset =
      'assets/images/enquiry_background.jpg';
}
