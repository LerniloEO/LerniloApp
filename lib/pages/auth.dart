import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../models/user.dart';
import '../provider/api_provider.dart';
import '../provider/translation_provider.dart';
import '../widgets/auth.dart';
import '../widgets/utils.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController(
    text: kDebugMode ? "franz.weingartz@gmx.de" : "",
  );
  final TextEditingController _passwordController = TextEditingController(
    text: kDebugMode ? "12345678" : "",
  );

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      final apiProvider = context.read<APIProvider>();
      try {
        await apiProvider.login(
          _emailController.text,
          _passwordController.text,
        );
      } on DioException {
        if (mounted) {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: TText("login-failed"),
              content: TText("login-failed-credentials"),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: TText("login-failed-dismiss"),
                ),
              ],
            ),
          );
        }
      }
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
    return Scaffold(
      body: Center(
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
                                await _submit();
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
                                      textAlign: TextAlign.center,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodyLarge,
                                    ),
                                  );
                                },
                                child: TText("login-forgot-password"),
                              ),
                              const SizedBox(width: 16),
                              TextButton(
                                onPressed: () {
                                  context.push("/signup");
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
      ),
    );
  }
}

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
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

  Future<void> _submit() async {
    final apiProvider = context.read<APIProvider>();

    if (_formKey.currentState!.validate()) {
      Widget? errorMessage;

      try {
        await apiProvider.signup(
          _emailController.text,
          _nameController.text,
          _passwordController.text,
          _selectedLanguage,
        );
      } on EmailAddressAlreadyExists {
        errorMessage = TText("signup-email-already-in-use");
      } on InvalidEmailAddress {
        errorMessage = TText("signup-email-invalid");
      } catch (e) {
        errorMessage = Text(e.toString());
        rethrow;
      }

      if (errorMessage != null && mounted) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: TText("signup-failed"),
            content: errorMessage,
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: TText("signup-failed-dismiss"),
              ),
            ],
          ),
        );
      }

      if (!mounted) return;

      if (apiProvider.user != null) {
        context.pop();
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
        child: SingleChildScrollView(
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
                          hintText: context.watch<TranslationProvider>().t(
                            "auth-password-confirm-label",
                          ),
                          validator: (value) {
                            if (value != _passwordController.text) {
                              return context.read<TranslationProvider>().t(
                                "auth-validation-passwords-no-match",
                              );
                            }
                            return null;
                          },
                          noAutofillHints: true,
                        ),
                        TextFormField(
                          decoration: InputDecoration(
                            labelText: context.watch<TranslationProvider>().t(
                              "auth-username-label",
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return context.read<TranslationProvider>().t(
                                "auth-validation-username-required",
                              );
                            }
                            if (value.length > 255) {
                              return context.read<TranslationProvider>().t(
                                "auth-validation-username-too-long",
                                {"maxChars": "255"},
                              );
                            }
                            return null;
                          },
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          keyboardType: TextInputType.name,
                          controller: _nameController,
                          textInputAction: TextInputAction.done,
                        ),
                        Consumer<APIProvider>(
                          builder: (_, apiProvider, _) =>
                              DropdownButtonFormField<String>(
                                initialValue: _selectedLanguage,
                                items: [
                                  for (var lang
                                      in apiProvider.supportedLanguages)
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
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: 250,
                          child: ElevatedButton(
                            onPressed: () async {
                              await _submit();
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
