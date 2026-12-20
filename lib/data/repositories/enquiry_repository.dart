import '../models/contact_enquiry.dart';

/// Sends contact-form enquiries.
///
/// IMPORTANT: [DemoEnquiryRepository] does NOT deliver messages anywhere – it
/// only simulates a successful request. Before launch, implement this
/// interface with a real backend (your own API, a form service or an email
/// function). Never put API keys or SMTP passwords in this Flutter code:
/// everything in a web build is visible to visitors. Call a server endpoint
/// that holds the secrets instead.
abstract class EnquiryRepository {
  Future<void> submit(ContactEnquiry enquiry);
}

class DemoEnquiryRepository implements EnquiryRepository {
  const DemoEnquiryRepository();

  @override
  Future<void> submit(ContactEnquiry enquiry) async {
    await Future<void>.delayed(const Duration(milliseconds: 900));
  }
}
