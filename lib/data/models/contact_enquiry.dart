import 'package:flutter/foundation.dart';

@immutable
class ContactEnquiry {
  const ContactEnquiry({
    required this.name,
    required this.email,
    required this.phone,
    required this.message,
    this.company = '',
    this.subject = '',
  });

  final String name;
  final String email;
  final String phone;
  final String company;
  final String subject;
  final String message;

  /// Plain-text version, used for the "send via WhatsApp" option.
  String toWhatsAppText() {
    final b = StringBuffer('Hello, I have an enquiry.\n\n')
      ..writeln('Name: $name');
    if (company.isNotEmpty) b.writeln('Company: $company');
    b
      ..writeln('Email: $email')
      ..writeln('Phone: $phone');
    if (subject.isNotEmpty) b.writeln('Subject: $subject');
    b
      ..writeln()
      ..write(message);
    return b.toString();
  }
}
