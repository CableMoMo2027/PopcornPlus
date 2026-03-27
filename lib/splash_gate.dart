import 'package:flutter/material.dart';
import 'auth/auth_storage.dart';

// Dummy AuthService class for demonstration; replace with your actual implementation or import.
class AuthService {
  Future<bool> isLoggedIn() async {
    // Replace with your actual authentication logic.
    return false;
  }
}

class SplashGate extends StatefulWidget {
  final AuthService auth;
  final Widget home;
  final Widget login;
  const SplashGate({super.key, required this.auth, required this.home, required this.login});

  @override
  State<SplashGate> createState() => _SplashGateState();
}

class _SplashGateState extends State<SplashGate> {
  late Future<bool> _f;

  @override
  void initState() {
    super.initState();
    _f = widget.auth.isLoggedIn();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _f,
      builder: (c, s) {
        if (!s.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final loggedIn = s.data!;
        return loggedIn ? widget.home : widget.login;
      },
    );
  }
}
