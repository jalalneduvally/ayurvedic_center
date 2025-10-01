import 'package:ayurvedic_centre/general/utils/app_images.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'widgets/login_form.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Pre-fill with test credentials
    _usernameController.text = 'test_user';
    _passwordController.text = '12345678';
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text:
                    'By creating or logging into an account you are agreeing with our',
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w300,
                  height: 1.50,
                  letterSpacing: 0.16,
                ),
              ),
              TextSpan(
                text: ' Terms and Conditions',

                style: const TextStyle(
                  color: Color(0xFF0028FC),
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  height: 1.50,
                  letterSpacing: 0.16,
                ),
              ),
              TextSpan(
                text: ' and ',
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w300,
                  height: 1.50,
                  letterSpacing: 0.16,
                ),
              ),
              TextSpan(
                text: 'Privacy Policy.',

                style: const TextStyle(
                  color: Color(0xFF0028FC),
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  height: 1.50,
                  letterSpacing: 0.16,
                ),
              ),
            ],
          ),
          textAlign: TextAlign.center,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset(
                AppImages.loginBanner,
                fit: BoxFit.cover,
                width: double.infinity,
                height: 234,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Login or register to book your appointments',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const Gap(30),

                    // Login Form
                    LoginForm(
                      formKey: _formKey,
                      usernameController: _usernameController,
                      passwordController: _passwordController,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
