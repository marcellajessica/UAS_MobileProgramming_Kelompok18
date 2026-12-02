
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'login_page_stub.dart'
    if (dart.library.js_interop)
        'package:google_sign_in_web/web_only.dart' as web;

import 'data.dart';
import 'database_helper.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  StreamSubscription<GoogleSignInAuthenticationEvent>? subscription;

  bool isLoading = false;
  bool hasNavigated = false;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();

    subscription =
        GoogleSignIn.instance.authenticationEvents.listen(
      (event) {
        if (event is GoogleSignInAuthenticationEventSignIn) {
          _loginSuccess(event.user);
        }
      },
      onError: (error) {
        if (mounted) {
          setState(() {
            isLoading = false;
            errorMessage = 'Google Login gagal: $error';
          });
        }
      },
    );
  }

  Future<void> _signIn() async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    try {
      if (GoogleSignIn.instance.supportsAuthenticate()) {
        final account =
            await GoogleSignIn.instance.authenticate();

        await _loginSuccess(account);
      }
    } catch (error) {
      hasNavigated = false;

      if (mounted) {
        setState(() {
          isLoading = false;
          errorMessage = 'Login gagal. Silakan coba lagi.';
        });
      }
    }
  }

 Future<void> _loginSuccess(GoogleSignInAccount account) async {
  if (!mounted || hasNavigated) return;

  hasNavigated = true;

  try {
    // Cek apakah akun sudah terdaftar.
    final existingUser =
        await DatabaseHelper.instance.getUser(account.email);

    // Buat data hanya jika akun benar-benar baru.
    if (existingUser == null) {
      await DatabaseHelper.instance.saveUser(
        email: account.email,
        name: account.displayName ?? account.email,
      );
    }

    // Ambil data akun dari database.
    final savedUser =
        await DatabaseHelper.instance.getUser(account.email);

    if (savedUser == null) {
      throw Exception('Data akun tidak ditemukan.');
    }

    currentUserEmail = account.email;
    userName = savedUser['name'] as String? ?? account.email;

    totalOrders =
        (savedUser['total_orders'] as num?)?.toInt() ?? 0;

    loyaltyPoints =
        (savedUser['loyalty_points'] as num?)?.toInt() ?? 0;

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const HomePage(),
      ),
    );
  } catch (error) {
    hasNavigated = false;

    if (mounted) {
      setState(() {
        isLoading = false;
        errorMessage = 'Gagal memuat data akun: $error';
      });
    }
  }
}
  @override
  void dispose() {
    subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pinkBackground,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.local_cafe_rounded,
                  size: 75,
                  color: roseMain,
                ),
                const SizedBox(height: 15),
                Text(
                  appName,
                  style: brandStyle(55, roseMain),
                ),
                const SizedBox(height: 10),
                const Text(
                  'A little sweetness in every moment.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: textSoft,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 45),
                const Text(
                  'Welcome to Cherinette!',
                  style: TextStyle(
                    color: textDark,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Sign in to enjoy your sweet experience.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: textSoft,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 30),
                if (kIsWeb)
                  SizedBox(
                    width: 280,
                    height: 48,
                    child: web.renderButton(),
                  )
                else
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: isLoading ? null : _signIn,
                      icon: const Icon(Icons.g_mobiledata),
                      label: const Text(
                        'Continue with Google',
                        style: TextStyle(fontSize: 15),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: roseMain,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                if (isLoading) ...[
                  const SizedBox(height: 20),
                  const CircularProgressIndicator(
                    color: roseMain,
                  ),
                ],
                if (errorMessage.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  Text(
                    errorMessage,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.red,
                      fontSize: 12,
                    ),
                  ),
                ],
                const SizedBox(height: 35),
                const Text(
                  'Discover desserts from around the world.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: textSoft,
                    fontSize: 12,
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
