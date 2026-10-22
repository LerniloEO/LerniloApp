import 'package:easy_localization/easy_localization.dart';
import 'package:email_validator/email_validator.dart';
import 'package:material_ui/material_ui.dart';

class EmailInput extends StatelessWidget {
  final TextEditingController _controller;
  final bool isNewUser;
  final void Function()? submit;
  final bool focus;

  const EmailInput({
    super.key,
    required TextEditingController controller,
    this.isNewUser = false,
    this.submit,
    this.focus = false,
  }) : _controller = controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(labelText: context.tr("auth-email-label")),
      validator: (value) => EmailValidator.validate(value ?? "")
          ? null
          : context.tr("auth-validation-invalid-email"),
      autocorrect: false,
      autofocus: focus,
      controller: _controller,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      keyboardType: TextInputType.emailAddress,
      autofillHints: [
        isNewUser ? AutofillHints.newUsername : AutofillHints.username,
        AutofillHints.email,
      ],
      textInputAction: submit != null
          ? TextInputAction.done
          : TextInputAction.next,
      onFieldSubmitted: submit != null ? (_) => submit!() : null,
    );
  }
}

class PasswordInput extends StatefulWidget {
  final TextEditingController _controller;
  final bool isNewPassword;
  final bool noAutofillHints;
  final void Function()? _submit;
  final String? hintText;
  final Function(String?)? additionalValidator;
  final bool focus;

  const PasswordInput({
    super.key,
    required TextEditingController controller,
    this.hintText,
    this.isNewPassword = false,
    this.noAutofillHints = false,
    String? Function(String?)? validator,
    void Function()? onSubmit,
    this.focus = false,
  }) : _controller = controller,
       _submit = onSubmit,
       additionalValidator = validator;

  @override
  State<PasswordInput> createState() => _PasswordInputState();
}

class _PasswordInputState extends State<PasswordInput> {
  bool visible = false;

  String? _validatePassword(String? value, BuildContext context) {
    if (value == null || value.length < 8) {
      return context.plural(
        "auth-validation-password-too-short",
        8,
        namedArgs: {"minChars": "8"},
      );
    }
    if (value.length > 128) {
      return context.plural(
        "auth-validation-password-too-long",
        128,
        namedArgs: {"maxChars": "128"},
      );
    }
    return widget.additionalValidator?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    final decoration =
        ((widget.hintText == null)
                ? InputDecoration(labelText: context.tr("auth-password-label"))
                : InputDecoration(labelText: widget.hintText))
            .copyWith(
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    visible = !visible;
                  });
                },
                icon: Icon(visible ? Icons.visibility : Icons.visibility_off),
              ),
            );

    return TextFormField(
      obscureText: !visible,
      decoration: decoration,
      validator: (value) => _validatePassword(value, context),
      controller: widget._controller,
      textInputAction: widget._submit != null
          ? TextInputAction.done
          : TextInputAction.next,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      autofocus: widget.focus,
      onFieldSubmitted: widget._submit != null
          ? (_) => widget._submit!()
          : null,
      autofillHints: widget.noAutofillHints
          ? null
          : [
              widget.isNewPassword
                  ? AutofillHints.newPassword
                  : AutofillHints.password,
            ],
    );
  }
}

class UsernameInput extends StatelessWidget {
  final TextEditingController controller;
  final void Function()? submit;
  final bool focus;

  const UsernameInput({
    super.key,
    required this.controller,
    this.submit,
    this.focus = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(labelText: context.tr("auth-username-label")),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return context.tr("auth-validation-username-required");
        }
        if (value.length > 255) {
          return context.plural(
            "auth-validation-username-too-long",
            255,
            namedArgs: {"maxChars": "255"},
          );
        }
        return null;
      },
      autovalidateMode: AutovalidateMode.onUserInteraction,
      keyboardType: TextInputType.name,
      controller: controller,
      autofocus: focus,
      textInputAction: submit != null
          ? TextInputAction.done
          : TextInputAction.next,
      onFieldSubmitted: submit != null ? (_) => submit!() : null,
    );
  }
}
