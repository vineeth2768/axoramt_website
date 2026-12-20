/// Builds sized Unsplash CDN URLs so the browser never downloads more pixels
/// than a layout needs. All demo photos are from Unsplash (free licence).
/// Replace them with AXORA's own product photography when available.
class ImageUrls {
  ImageUrls._();

  static const String _base = 'https://images.unsplash.com/photo-';

  static String unsplash(String photoId, {int width = 1200}) =>
      '$_base$photoId?auto=format&fit=crop&w=$width&q=75';

  // Page banners and editorial images.
  static const String heroHome = '1768085091650-e8e89ef57b76';
  static const String heroProducts = '1764422743505-97c9ea0e43f2';
  static const String heroAbout = '1485083269755-a7b559a4fe5e';
  static const String aboutTeam = '1587582423116-ec07293f0395';
  static const String aboutSite = '1541888946425-d81bb19240f5';
  static const String aboutWorkshop = '1496247749665-49cf5b1022e9';
  static const String heroServices = '1625047509248-ec889cbff17f';
  static const String servicesParts = '1717386255773-1e3037c81788';
  static const String heroContact = '1535732759880-bbd5c7265e3f';
  static const String enquiryBackground = '1764856601179-dfeca7b37e4c';
  static const String notFound = '1580901369227-308f6f40bdeb';
}
