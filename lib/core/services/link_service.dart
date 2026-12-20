import 'package:url_launcher/url_launcher.dart';

import '../constants/app_constants.dart';

/// Opens phone, email, map and external web links.
class LinkService {
  const LinkService();

  Future<bool> callPhone() =>
      _launch(Uri(scheme: 'tel', path: AppConstants.phoneDial));

  Future<bool> sendEmail({String? subject}) => _launch(
        Uri(
          scheme: 'mailto',
          path: AppConstants.email,
          query: subject == null
              ? null
              : 'subject=${Uri.encodeComponent(subject)}',
        ),
      );

  Future<bool> openMap() => _launch(
        Uri.https('www.google.com', '/maps/search/', {
          'api': '1',
          'query': AppConstants.fullAddress,
        }),
        newTab: true,
      );

  Future<bool> openExternal(String url) =>
      _launch(Uri.parse(url), newTab: true);

  Future<bool> _launch(Uri uri, {bool newTab = false}) async {
    try {
      return await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
        webOnlyWindowName: newTab ? '_blank' : '_self',
      );
    } on Exception {
      return false;
    }
  }
}
