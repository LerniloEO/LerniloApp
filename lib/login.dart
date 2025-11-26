import 'package:email_validator/email_validator.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vokabeltrainerapp/navigation_service.dart';
import 'package:vokabeltrainerapp/providers.dart';
import 'package:vokabeltrainerapp/utils.dart';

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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.lock,
              size: 64,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 16),
            Text(
              "Please log in to continue",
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
                          child: Text("Login"),
                        ),
                      ),
                      const SizedBox(height: 32),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          TextButton(
                            onPressed: () {
                              showNotImplementedDialog("Passwort resetting");
                            },
                            child: Text("Forgot password"),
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
                            child: Text("Create account"),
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

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      try {
        final api = context.read<APIProvider>();
        await api.signup(
          _emailController.text,
          _passwordController.text,
          _nameController.text,
        );
      } on EmailAddressAlreadyExists {
        showDialog(
          context: appNavigatorKey.currentContext!,
          builder: (context) => AlertDialog(
            title: Text("Signup failed"),
            content: Text("The email address is already registered."),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text("OK"),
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
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.how_to_reg,
                size: 64,
                color: Theme.of(context).primaryColor,
              ),
              const SizedBox(height: 24),
              Text(
                "Please signup to continue",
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
                        PasswordInput(controller: _passwordController),
                        PasswordInput(controller: _passwordConfirmController),
                        TextFormField(
                          decoration: InputDecoration(labelText: "Name"),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please enter your name.";
                            }
                            if (value.length > 255) {
                              return "Name cannot be longer than 255 characters.";
                            }
                            return null;
                          },
                          keyboardType: TextInputType.name,
                          controller: _nameController,
                          textInputAction: TextInputAction.done,
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: 250,
                          child: ElevatedButton(
                            onPressed: () async {
                              _submit();
                            },
                            child: Text("Signup"),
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
  const EmailInput({super.key, required TextEditingController controller})
    : _controller = controller;

  final TextEditingController _controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Email"),
      validator: (value) => EmailValidator.validate(value ?? "")
          ? null
          : "Please enter a valid email address!",
      autocorrect: false,
      autofocus: true,
      controller: _controller,
      textInputAction: TextInputAction.next,
    );
  }
}

class PasswordInput extends StatelessWidget {
  const PasswordInput({
    super.key,
    required TextEditingController controller,
    String? Function(String?)? validator,
    void Function()? onSubmit,
  }) : _controller = controller,
       _submit = onSubmit;

  final TextEditingController _controller;
  final void Function()? _submit;

  String? _validatePassword(String? value) {
    if (value == null || value.length < 8) {
      return "Please input at least 8 characters.";
    }
    if (value.length > 128) {
      return "Please input max 128 characters.";
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: true,
      decoration: const InputDecoration(labelText: "Password"),
      validator: _validatePassword,
      controller: _controller,
      textInputAction: _submit != null
          ? TextInputAction.done
          : TextInputAction.next,
      onFieldSubmitted: _submit != null ? (_) => _submit!() : null,
    );
  }
}

class AuthGate extends StatelessWidget {
  final Widget child;

  const AuthGate({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final isLoggedIn = context.select<APIProvider, Object?>(
      (state) => state.user,
    );

    return isLoggedIn != null ? child : LoginOverlay();
  }
}

class LoginOverlay extends StatelessWidget {
  const LoginOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: LoginWidget());
  }
}
