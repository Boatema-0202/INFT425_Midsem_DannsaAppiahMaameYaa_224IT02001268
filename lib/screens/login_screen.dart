import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import '../models/students.dart';
import '../utils/navigation_helper.dart';
import '../widgets/app_text_field.dart';
import 'profile_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _signIn() {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    // For this exercise, we just print entered credentials.
    // A real app would authenticate with Firebase Auth.
    debugPrint('Sign in requested with email: $email, password: $password');

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Signed in as $email')),
    );
  }

  void _goToProfile() {
    final student = Student(
      name: 'Maame Yaa',
      studentID: '224IT02001268',
      programme: 'INFT',
      level: 200,
    );

    NavigationHelper.push(context, ProfileScreen(student: student));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: AppConstants.screenPadding,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppTextField(
              controller: _emailController,
              label: 'Email',
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: AppConstants.spacingMD),
            AppTextField(
              controller: _passwordController,
              label: 'Password',
              obscureText: true,
            ),
            const SizedBox(height: AppConstants.spacingXL),
            ElevatedButton(
              onPressed: _signIn,
              child: const Text('Sign in'),
            ),
            const SizedBox(height: AppConstants.spacingMD),
            TextButton(
              onPressed: _goToProfile,
              child: const Text('Profile'),
            ),
          ],
        ),
      ),
    );
  }
}
