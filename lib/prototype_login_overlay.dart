import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const AuthPrototypeApp());
}

class AuthPrototypeApp extends StatelessWidget {
  const AuthPrototypeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthState(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData.from(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        ),
        home: const AuthOverlayPage(),
      ),
    );
  }
}

class AuthState extends ChangeNotifier {
  bool _isLoggedIn = false;

  bool get isLoggedIn => _isLoggedIn;

  Future<void> login() async {
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }
}

class AuthOverlayPage extends StatelessWidget {
  const AuthOverlayPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isLoggedIn = context.select<AuthState, bool>(
      (state) => state.isLoggedIn,
    );

    return isLoggedIn ? const _LoggedInHome() : const _LoginBlockingOverlay();
  }
}

class _LoggedInHome extends StatelessWidget {
  const _LoggedInHome();

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthState>();

    return Scaffold(
      appBar: AppBar(title: const Text('Prototype Home')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Welcome back! You are logged in.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: authState.logout,
              child: const Text('Logout'),
            ),
          ],
        ),
      ),
    );
  }
}

class _LoginBlockingOverlay extends StatelessWidget {
  const _LoginBlockingOverlay();

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthState>();

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.lock, size: 64, color: Colors.indigo),
            const SizedBox(height: 16),
            Text(
              'Please log in to continue',
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              'This overlay blocks the app until a user signs in.',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: authState.login,
                child: const Text('Log in now'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
