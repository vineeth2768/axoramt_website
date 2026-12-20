import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../../../core/services/whatsapp_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/responsive.dart';
import '../../../data/models/contact_enquiry.dart';
import '../../../providers/contact_provider.dart';

/// Contact form. Validation rules and submission state live in
/// [ContactProvider]; this widget only owns the text controllers.
class ContactForm extends StatefulWidget {
  const ContactForm({super.key});

  @override
  State<ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<ContactForm> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _company = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _subject = TextEditingController();
  final _message = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Start fresh if the user left the page after a previous submission.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final provider = context.read<ContactProvider>();
      if (provider.status != SubmissionStatus.idle) provider.reset();
    });
  }

  @override
  void dispose() {
    for (final c in [_name, _company, _email, _phone, _subject, _message]) {
      c.dispose();
    }
    super.dispose();
  }

  ContactEnquiry _enquiry() => ContactEnquiry(
        name: _name.text.trim(),
        company: _company.text.trim(),
        email: _email.text.trim(),
        phone: _phone.text.trim(),
        subject: _subject.text.trim(),
        message: _message.text.trim(),
      );

  bool _validate() {
    context.read<ContactProvider>().markSubmitAttempted();
    return _formKey.currentState?.validate() ?? false;
  }

  Future<void> _submit() async {
    if (!_validate()) return;
    final ok = await context.read<ContactProvider>().submit(_enquiry());
    if (!mounted || !ok) return;
    _formKey.currentState?.reset();
    for (final c in [_name, _company, _email, _phone, _subject, _message]) {
      c.clear();
    }
  }

  Future<void> _sendViaWhatsApp() async {
    if (!_validate()) return;
    final messenger = ScaffoldMessenger.of(context);
    final opened = await context
        .read<WhatsAppService>()
        .openCustomEnquiry(_enquiry().toWhatsAppText());
    if (!opened) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Could not open WhatsApp.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ContactProvider>();
    if (provider.isSuccess) return _SuccessPanel(onReset: provider.reset);

    final isMobile = Responsive.isMobile(context);
    final autovalidate = provider.autoValidate
        ? AutovalidateMode.onUserInteraction
        : AutovalidateMode.disabled;

    Widget pair(Widget a, Widget b) => isMobile
        ? Column(children: [a, const SizedBox(height: 18), b])
        : Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: a),
              const SizedBox(width: 18),
              Expanded(child: b),
            ],
          );

    return Form(
      key: _formKey,
      autovalidateMode: autovalidate,
      child: AutofillGroup(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            pair(
              _Field(
                controller: _name,
                label: 'Full name *',
                validator: provider.validateName,
                maxLength: 80,
                autofill: AutofillHints.name,
              ),
              _Field(
                controller: _company,
                label: 'Company',
                validator: provider.validateCompany,
                maxLength: 120,
                autofill: AutofillHints.organizationName,
              ),
            ),
            const SizedBox(height: 18),
            pair(
              _Field(
                controller: _email,
                label: 'Email *',
                validator: provider.validateEmail,
                maxLength: 120,
                keyboardType: TextInputType.emailAddress,
                autofill: AutofillHints.email,
              ),
              _Field(
                controller: _phone,
                label: 'Phone *',
                validator: provider.validatePhone,
                maxLength: 20,
                keyboardType: TextInputType.phone,
                autofill: AutofillHints.telephoneNumber,
                formatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9+()\- ]')),
                ],
              ),
            ),
            const SizedBox(height: 18),
            _Field(
              controller: _subject,
              label: 'Product or subject',
              hint: 'e.g. Wheel loader quotation',
              validator: provider.validateSubject,
              maxLength: 120,
            ),
            const SizedBox(height: 18),
            _Field(
              controller: _message,
              label: 'Message *',
              hint: 'Tell us about your project, quantities and timeline',
              validator: provider.validateMessage,
              maxLength: 2000,
              maxLines: 6,
            ),
            if (provider.status == SubmissionStatus.failure) ...[
              const SizedBox(height: 16),
              Text(
                provider.errorMessage ?? 'Something went wrong.',
                style: AppText.body(size: 15, color: AppColors.error),
              ),
            ],
            const SizedBox(height: 28),
            Wrap(
              spacing: 16,
              runSpacing: 12,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                SizedBox(
                  width: isMobile ? double.infinity : null,
                  child: ElevatedButton(
                    onPressed: provider.isSubmitting ? null : _submit,
                    child: provider.isSubmitting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.white,
                            ),
                          )
                        : const Text('SEND ENQUIRY'),
                  ),
                ),
                SizedBox(
                  width: isMobile ? double.infinity : null,
                  child: OutlinedButton.icon(
                    onPressed: provider.isSubmitting ? null : _sendViaWhatsApp,
                    icon: const FaIcon(
                      FontAwesomeIcons.whatsapp,
                      size: 18,
                      color: AppColors.whatsAppDark,
                    ),
                    label: const Text('SEND VIA WHATSAPP'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              '* Required fields. We use your details only to reply to your '
              'enquiry.',
              style: AppText.body(size: 13.5),
            ),
          ],
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.controller,
    required this.label,
    required this.validator,
    required this.maxLength,
    this.hint,
    this.keyboardType,
    this.maxLines = 1,
    this.autofill,
    this.formatters,
  });

  final TextEditingController controller;
  final String label;
  final String? hint;
  final FormFieldValidator<String> validator;
  final int maxLength;
  final TextInputType? keyboardType;
  final int maxLines;
  final String? autofill;
  final List<TextInputFormatter>? formatters;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: maxLines > 1 ? TextInputType.multiline : keyboardType,
      maxLines: maxLines,
      maxLength: maxLength,
      inputFormatters: formatters,
      autofillHints: autofill == null ? null : [autofill!],
      textInputAction:
          maxLines > 1 ? TextInputAction.newline : TextInputAction.next,
      style: AppText.body(size: 16, color: AppColors.text),
      decoration: AppTheme.inputDecoration(label: label, hint: hint)
          .copyWith(counterText: '', alignLabelWithHint: maxLines > 1),
    );
  }
}

class _SuccessPanel extends StatelessWidget {
  const _SuccessPanel({required this.onReset});

  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.check_circle_outline,
            size: 48,
            color: AppColors.success,
          ),
          const SizedBox(height: 18),
          Text(
            'THANK YOU – ENQUIRY RECEIVED',
            style: AppText.display(size: 32),
          ),
          const SizedBox(height: 12),
          Text(
            'Our team will get back to you shortly. For an urgent request, '
            'message us on WhatsApp.',
            style: AppText.body(size: 16),
          ),
          const SizedBox(height: 24),
          OutlinedButton(
            onPressed: onReset,
            child: const Text('SEND ANOTHER ENQUIRY'),
          ),
        ],
      ),
    );
  }
}
