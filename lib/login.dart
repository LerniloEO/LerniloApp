import 'package:email_validator/email_validator.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:lernilo/provider/api_provider.dart';
import 'package:lernilo/models.dart';
import 'package:lernilo/shared_config.dart';
import 'package:lernilo/provider/translation_provider.dart';
import 'package:lernilo/utils.dart';
import 'package:provider/provider.dart';

class LoginWidget extends StatefulWidget {
  const LoginWidget({super.key});

  @override
  State<LoginWidget> createState() => _LoginWidgetState();
}

class _LoginWidgetState extends State<LoginWidget> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController(
    text: kDebugMode ? "franz.weingartz@gmx.de" : "",
  );
  final TextEditingController _passwordController = TextEditingController(
    text: kDebugMode ? "12345678" : "",
  );

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      final api = context.read<APIProvider>();
      await api.login(_emailController.text, _passwordController.text);
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: AutofillGroup(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.lock,
                size: 64,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 16),
              TText(
                "login-title",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: 350,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        EmailInput(controller: _emailController),
                        PasswordInput(
                          controller: _passwordController,
                          onSubmit: _submit,
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: 250,
                          child: ElevatedButton(
                            onPressed: () async {
                              _submit();
                            },
                            child: TText("login-submit-button"),
                          ),
                        ),
                        const SizedBox(height: 32),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TextButton(
                              onPressed: () {
                                showNotImplementedDialog(
                                  child: TText(
                                    "auth-password-reset-not-implemented",
                                  ),
                                );
                              },
                              child: TText("login-forgot-password"),
                            ),
                            const SizedBox(width: 16),
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => SignupWidget(),
                                  ),
                                );
                              },
                              child: TText("login-create-account"),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SignupWidget extends StatefulWidget {
  const SignupWidget({super.key});

  @override
  State<SignupWidget> createState() => _SignupWidgetState();
}

class _SignupWidgetState extends State<SignupWidget> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController(
    text: kDebugMode ? "12345678" : "",
  );
  final TextEditingController _passwordConfirmController =
      TextEditingController(text: kDebugMode ? "12345678" : "");
  final TextEditingController _nameController = TextEditingController(
    text: kDebugMode ? "Franz Weingartz" : "",
  );
  String _selectedLanguage = "eng";

  bool _isLoading = true;
  List<Language> _languages = [];

  @override
  void initState() {
    super.initState();
    _loadLanguages();
  }

  /*
  TODO: remove _isLoading since it is no longer required
   (languages are loaded on startup)
  */
  Future<void> _loadLanguages() async {
    final languages = context.read<APIProvider>().supportedLanguages;

    if (!mounted) return;

    setState(() {
      _languages = languages;
      _isLoading = false;
    });
  }

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      try {
        final api = context.read<APIProvider>();
        await api.signup(
          _emailController.text,
          _nameController.text,
          _passwordController.text,
          _selectedLanguage,
        );
      } on EmailAddressAlreadyExists {
        showDialog(
          context: appNavigatorKey.currentContext!,
          builder: (context) => AlertDialog(
            title: TText("signup-failed"),
            content: TText("signup-email-already-in-use"),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: TText("signup-failed-dismiss"),
              ),
            ],
          ),
        );
      }

      if (!mounted) return;

      final api = context.read<APIProvider>();

      if (api.user != null) {
        Navigator.of(context).pop();
      }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _passwordConfirmController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: _isLoading
            ? CircularProgressIndicator()
            : SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.how_to_reg,
                      size: 64,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: 24),
                    TText(
                      "signup-title",
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: 350,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              EmailInput(
                                controller: _emailController,
                                isNewUser: true,
                              ),
                              PasswordInput(
                                controller: _passwordController,
                                isNewPassword: true,
                              ),
                              PasswordInput(
                                controller: _passwordConfirmController,
                                hintText: context
                                    .watch<TranslationProvider>()
                                    .t("auth-password-confirm-label"),
                                validator: (value) {
                                  if (value != _passwordController.text) {
                                    return context
                                        .read<TranslationProvider>()
                                        .t(
                                          "auth-validation-passwords-no-match",
                                        );
                                  }
                                  return null;
                                },
                                noAutofillHints: true,
                              ),
                              TextFormField(
                                decoration: InputDecoration(
                                  labelText: context
                                      .watch<TranslationProvider>()
                                      .t("auth-username-label"),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return context
                                        .read<TranslationProvider>()
                                        .t("auth-validation-username-required");
                                  }
                                  if (value.length > 255) {
                                    return context
                                        .read<TranslationProvider>()
                                        .t(
                                          "auth-validation-username-too-long",
                                          {"maxChars": "255"},
                                        );
                                  }
                                  return null;
                                },
                                autovalidateMode:
                                    AutovalidateMode.onUserInteraction,
                                keyboardType: TextInputType.name,
                                controller: _nameController,
                                textInputAction: TextInputAction.done,
                              ),
                              DropdownButtonFormField<String>(
                                initialValue: _selectedLanguage,
                                items: [
                                  for (var lang in _languages)
                                    DropdownMenuItem(
                                      value: lang.id,
                                      child: Text(lang.name),
                                    ),
                                ],
                                onChanged: (value) {
                                  if (value == null) return;
                                  setState(() {
                                    _selectedLanguage = value;
                                  });
                                },
                              ),
                              const SizedBox(height: 24),
                              SizedBox(
                                width: 250,
                                child: ElevatedButton(
                                  onPressed: () async {
                                    _submit();
                                  },
                                  child: TText("signup-submit-button"),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}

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

class AuthGate extends StatelessWidget {
  final Widget child;

  const AuthGate({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final isLoggedIn = context.select<APIProvider, bool>(
      (state) => state.isLoggedIn,
    );
    final isLoading = context.select<APIProvider, bool>(
      (state) => state.isLoading,
    );

    if (isLoading) {
      return Scaffold(
        body: Center(
          child: CircularProgressIndicator(
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      );
    }

    return isLoggedIn ? child : LoginOverlay();
  }
}

class LoginOverlay extends StatelessWidget {
  const LoginOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: LoginWidget());
  }
}
