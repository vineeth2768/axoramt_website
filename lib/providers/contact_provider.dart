import 'package:flutter/foundation.dart';

import '../core/utils/validators.dart';
import '../data/models/contact_enquiry.dart';
import '../data/repositories/enquiry_repository.dart';

enum SubmissionStatus { idle, submitting, success, failure }

/// Contact form validation rules and submission state.
/// Text controllers stay in the widget; rules and state live here.
class ContactProvider extends ChangeNotifier {
  ContactProvider(this._repository);

  final EnquiryRepository _repository;

  SubmissionStatus _status = SubmissionStatus.idle;
  String? _errorMessage;
  bool _autoValidate = false;

  SubmissionStatus get status => _status;
  String? get errorMessage => _errorMessage;
  bool get isSubmitting => _status == SubmissionStatus.submitting;
  bool get isSuccess => _status == SubmissionStatus.success;

  /// After the first submit attempt, fields re-validate as the user types.
  bool get autoValidate => _autoValidate;

  String? validateName(String? v) => Validators.name(v);
  String? validateEmail(String? v) => Validators.email(v);
  String? validatePhone(String? v) => Validators.phone(v);
  String? validateCompany(String? v) => Validators.optionalText(v);
  String? validateSubject(String? v) => Validators.optionalText(v);
  String? validateMessage(String? v) => Validators.message(v);

  /// Runs all rules without the UI – useful for tests.
  bool isValid(ContactEnquiry e) =>
      validateName(e.name) == null &&
      validateEmail(e.email) == null &&
      validatePhone(e.phone) == null &&
      validateCompany(e.company) == null &&
      validateSubject(e.subject) == null &&
      validateMessage(e.message) == null;

  void markSubmitAttempted() {
    if (_autoValidate) return;
    _autoValidate = true;
    notifyListeners();
  }

  Future<bool> submit(ContactEnquiry enquiry) async {
    if (isSubmitting) return false;
    if (!isValid(enquiry)) {
      markSubmitAttempted();
      return false;
    }
    _status = SubmissionStatus.submitting;
    _errorMessage = null;
    notifyListeners();
    try {
      await _repository.submit(enquiry);
      _status = SubmissionStatus.success;
      _autoValidate = false;
      notifyListeners();
      return true;
    } on Exception {
      _status = SubmissionStatus.failure;
      _errorMessage = 'Sorry, your enquiry could not be sent. Please try '
          'again or contact us on WhatsApp.';
      notifyListeners();
      return false;
    }
  }

  void reset() {
    _status = SubmissionStatus.idle;
    _errorMessage = null;
    _autoValidate = false;
    notifyListeners();
  }
}
