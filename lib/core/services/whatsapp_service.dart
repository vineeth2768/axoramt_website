import 'package:url_launcher/url_launcher.dart';

import '../../data/models/product.dart';
import '../constants/app_constants.dart';

/// The single place that knows how WhatsApp enquiries are built and opened.
///
/// Uses the universal https://wa.me/<number>?text=<message> link, which opens
/// the WhatsApp app on phones and WhatsApp Web (or the desktop app) on
/// computers. Widgets never build WhatsApp URLs themselves – they call this
/// service (usually through `WhatsAppEnquiryButton`).
class WhatsAppService {
  const WhatsAppService({required this.phoneNumber});

  /// International format, e.g. 9715XXXXXXXX. Non-digits are stripped.
  final String phoneNumber;

  String get _digits => phoneNumber.replaceAll(RegExp(r'[^0-9]'), '');

  static const String generalMessage =
      'Hello ${AppConstants.brandShort}, I would like to know more about your '
      'machinery and services. Please get in touch with me.';

  /// Builds the prefilled enquiry text for one product.
  String generateMessage(Product product) =>
      'Hello, I am interested in your ${product.name}. '
      'Please share more details, pricing and availability.'
      '\n\nProduct ID: ${product.id.toUpperCase()}';

  /// Builds the wa.me link with the message safely URL-encoded.
  String generateWhatsAppUrl(String message) =>
      'https://wa.me/$_digits?text=${Uri.encodeComponent(message)}';

  /// Opens a general (non-product) enquiry. Returns false if nothing could
  /// be opened so the caller can tell the user.
  Future<bool> openGeneralEnquiry() => _open(generalMessage);

  /// Opens an enquiry prefilled with [product]'s name.
  Future<bool> openProductEnquiry(Product product) =>
      _open(generateMessage(product));

  /// Opens an enquiry with a custom message (e.g. from the contact form).
  Future<bool> openCustomEnquiry(String message) => _open(message);

  Future<bool> _open(String message) async {
    final uri = Uri.parse(generateWhatsAppUrl(message));
    try {
      return await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
        webOnlyWindowName: '_blank',
      );
    } on Exception {
      return false;
    }
  }
}
