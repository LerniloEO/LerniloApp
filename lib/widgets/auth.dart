import 'package:email_validator/email_validator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../provider/translation_provider.dart';

class EmailInput extends StatelessWidget {
  const EmailInput({
    super.key,
    required TextEditingController controller,
    this.isNewUser = false,
  }) : _controller = controller;

  final TextEditingController _controller;
  final bool isNewUser;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: context.watch<TranslationProvider>().t("auth-email-label"),
      ),
      validator: (value) => EmailValidator.validate(value ?? "")
          ? null
          : context.read<TranslationProvider>().t(
              "auth-validation-invalid-email",
            ),
      autocorrect: false,
      autofocus: true,
      controller: _controller,
      textInputAction: TextInputAction.next,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      keyboardType: TextInputType.emailAddress,
      autofillHints: [
        isNewUser ? AutofillHints.newUsername : AutofillHints.username,
        AutofillHints.email,
      ],
    );
  }
}

class PasswordInput extends StatelessWidget {
  const PasswordInput({
    super.key,
    required TextEditingController controller,
    this.hintText,
    this.isNewPassword = false,
    this.noAutofillHints = false,
    String? Function(String?)? validator,
    void Function()? onSubmit,
  }) : _controller = controller,
       _submit = onSubmit,
       additionalValidator = validator;

  final TextEditingController _controller;
  final bool isNewPassword;
  final bool noAutofillHints;
  final void Function()? _submit;
  final String? hintText;
  final Function(String?)? additionalValidator;

  String? _validatePassword(String? value, BuildContext context) {
    if (value == null || value.length < 8) {
      return context.read<TranslationProvider>().t(
        "auth-validation-password-too-short",
        {"minChars": "8"},
      );
    }
    if (value.length > 128) {
      return context.read<TranslationProvider>().t(
        "auth-validation-password-too-long",
        {"maxChars": "128"},
      );
    }
    return additionalValidator?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    final decoration = (hintText == null)
        ? InputDecoration(
            labelText: context.watch<TranslationProvider>().t(
              "auth-password-label",
            ),
          )
        : InputDecoration(labelText: hintText);

    return TextFormField(
      obscureText: true,
      decoration: decoration,
      validator: (value) => _validatePassword(value, context),
      controller: _controller,
      textInputAction: _submit != null
          ? TextInputAction.done
          : TextInputAction.next,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      onFieldSubmitted: _submit != null ? (_) => _submit() : null,
      autofillHints: noAutofillHints
          ? null
          : [
              isNewPassword
                  ? AutofillHints.newPassword
                  : AutofillHints.password,
            ],
    );
  }
}
