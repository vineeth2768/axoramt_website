/// Bundled page photos, plus a helper that builds sized Unsplash CDN URLs for
/// any photo id passed to `AppNetworkImage`. The demo photos are from Unsplash
/// (free licence). Replace them with AXORA's own photography when available.
class ImageUrls {
  ImageUrls._();

  static const String _base = 'https://images.unsplash.com/photo-';

  static String unsplash(String photoId, {int width = 1200}) =>
      '$_base$photoId?auto=format&fit=crop&w=$width&q=75';

  // Page banners and editorial images.
  static const String heroAbout = 'assets/images/hero_about.jpg';
  static const String aboutSite = 'assets/images/about_site.jpg';
  static const String aboutWorkshop = 'assets/images/about_workshop.jpg';
  static const String heroServices = 'assets/images/hero_services.jpg';
  static const String servicesParts = 'assets/images/services_parts.jpg';
  static const String heroContact = 'assets/images/hero_contact.jpg';
  static const String notFound = 'assets/images/not_found.jpg';

  /// On-site photo for a product division card.
  static String? division(String categoryId) => switch (categoryId) {
        'bar-bending-machinery' => aboutSite,
        'concrete-machinery' => 'assets/images/gallery_2.jpg',
        'compaction-equipment' => 'assets/images/enquiry_background.jpg',
        _ => null,
      };

  /// One photo per entry of `CompanyContent.services`, in the same order.
  static const List<String> servicePhotos = [
    'assets/images/gallery_3.jpg',
    heroServices,
    aboutWorkshop,
    servicesParts,
    heroAbout,
  ];
}
