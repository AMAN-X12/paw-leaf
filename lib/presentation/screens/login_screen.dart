
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../data/auth_service.dart';
import '../widgets/primary_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isLogin = true;
  bool hidePassword = true;
  bool loading = false;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _say(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> submit() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      _say('Please enter email and password');
      return;
    }
    if (!email.contains('@')) {
      _say('Please enter a valid email');
      return;
    }
    if (password.length < 6) {
      _say('Password must be at least 6 characters');
      return;
    }

    setState(() => loading = true);
    try {
      if (isLogin) {
        await AuthService.signIn(email, password);
      } else {
        await AuthService.signUp(email, password);
      }
      // The router guard sends us to /home when the login works.
    } on FirebaseAuthException catch (e) {
      _say(AuthService.message(e));
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  Future<void> _forgotPassword() async {
    final email = emailController.text.trim();
    if (!email.contains('@')) {
      _say('Type your email first, then tap "Forgot password?"');
      return;
    }
    try {
      await AuthService.resetPassword(email);
      _say('Reset link sent to $email');
    } on FirebaseAuthException catch (e) {
      _say(AuthService.message(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 55),

                    // Logo
                    Container(
                      height: 90,
                      width: 90,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.border,
                          style: BorderStyle.solid,
                        ),
                      ),
                      child: const Icon(
                        Icons.pets,
                        size: 42,
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'PawLeaf',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Text(
                      'Pet & plant care diary',
                      style: TextStyle(
                        color: AppColors.secondaryText,
                      ),
                    ),

                    const SizedBox(height: 35),

                    // Login / Sign Up selector
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.border,
                        ),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        children: [
                          tabButton('Log in', true),
                          tabButton('Sign up', false),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // Email
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Email'),
                    ),

                    const SizedBox(height: 7),

                    TextField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        hintText: 'name@example.com',
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Password
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Password'),
                    ),

                    const SizedBox(height: 7),

                    TextField(
                      controller: passwordController,
                      obscureText: hidePassword,
                      decoration: InputDecoration(
                        hintText: 'Password',
                        suffixIcon: IconButton(tooltip: 'Show or hide password', 
                          onPressed: () {
                            setState(() {
                              hidePassword = !hidePassword;
                            });
                          },
                          icon: Icon(
                            hidePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    PrimaryButton(
                      label: loading
                          ? 'Please wait...'
                          : (isLogin ? 'Log in' : 'Sign up'),
                      onPressed: loading ? () {} : submit,
                    ),

                    const SizedBox(height: 12),

                    if (isLogin)
                      TextButton(
                        onPressed: _forgotPassword,
                        child: const Text(
                          'Forgot password?',
                          style: TextStyle(
                            color: AppColors.primary,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),

                    const SizedBox(height: 30),

                    const Text(
                      'Privacy policy   |   Terms',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.secondaryText,
                      ),
                    ),

                    const SizedBox(height: 25),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget tabButton(String text, bool loginTab) {
    final selected = isLogin == loginTab;

    return Expanded(
      child: Semantics(
        // Accessibility fix: a screen reader now announces these as buttons
        button: true,
        selected: selected,
        label: text,
        excludeSemantics: true,
        onTap: () => setState(() => isLogin = loginTab),
        child: GestureDetector(
        onTap: () {
          setState(() {
            isLogin = loginTab;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: selected ? Colors.white : AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        ),
      ),
    );
  }
}
