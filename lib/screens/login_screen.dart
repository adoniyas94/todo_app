import 'package:flutter/material.dart';
import 'package:todo_app/models/user_data.dart';

import '../theme/app_palette.dart';

import '../widgets/input_field.dart';

import 'tasks_screen.dart';

import 'package:firebase_auth/firebase_auth.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isSignUp = false; // false = Log In, true = Sign Up
  bool hidePassword = true;
  bool hideConfirm = true;
  bool agreeTerms = false; // Sign Up checkbox

  // These let us read what the user typed
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  // Shows a small message at the bottom of the screen
  void _showMessage(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  // Checks the form. If everything is fine, opens the Tasks screen.
  Future<void> submit() async {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;
    final confirm = confirmController.text;

    // Sign Up only
    if (isSignUp && name.isEmpty) {
      _showMessage('Please enter your full name');
      return; // stop here
    }

    // Both modes
    if (!email.contains('@') || !email.contains('.')) {
      _showMessage('Please enter a valid email');
      return;
    }
    if (password.isEmpty) {
      _showMessage('Please enter your password');
      return;
    }

    // Sign Up only
    if (isSignUp) {
      if (password.length < 6) {
        _showMessage('Password must be at least 6 characters');
        return;
      }
      if (password != confirm) {
        _showMessage('Passwords do not match');
        return;
      }
      if (!agreeTerms) {
        _showMessage('Please accept the Terms and Privacy Policy');
        return;
      }
    }
    // Talk to Firebase
    try {
      if (isSignUp) {
        // Create the account
        final result = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(email: email, password: password);

        await result.user?.updateDisplayName(name); // save the name
        userName = name;
      } else {
        // Log in
        final result = await FirebaseAuth.instance
            .signInWithEmailAndPassword(email: email, password: password);

        userName = result.user?.displayName ?? email.split('@')[0];
      }

      userEmail = email;
      goToTasks();
    } on FirebaseAuthException catch (e) {
      _showMessage(_errorText(e.code));
    }
  }

  // Turns a Firebase error code into a friendly message
  String _errorText(String code) {
    switch (code) {
      case 'email-already-in-use':
        return 'An account with this email already exists';
      case 'invalid-email':
        return 'This email is not valid';
      case 'weak-password':
        return 'Password is too weak';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Wrong email or password';
      case 'network-request-failed':
        return 'No internet connection';
      case 'operation-not-allowed':
        return 'Email sign-in is not enabled in Firebase yet';
      default:
        return 'Something went wrong ($code)';
    }
  }

  // Sends a password reset email to the address typed in the Email box
  Future<void> forgotPassword() async {
    final email = emailController.text.trim();

    if (!email.contains('@') || !email.contains('.')) {
      _showMessage('Type your email in the box above first');
      return;
    }

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      _showMessage(
        'If an account exists for $email, a reset link was sent. '
        'Check your inbox and spam folder.',
      );
    } on FirebaseAuthException catch (e) {
      _showMessage(_errorText(e.code));
    }
  }

  // Opens the Tasks screen and removes the login screen behind it
  void goToTasks() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const TasksScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    const p = oceanSkyLight;

    return Scaffold(
      backgroundColor: p.screenBg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ---------- Logo and title (same as before) ----------
              Center(
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: p.primary,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Icon(
                    Icons.check_box_outlined,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'TO ',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: p.textMain,
                    ),
                  ),
                  Text(
                    'DO',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: p.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              // NEW: subtitle changes with the mode
              Text(
                isSignUp
                    ? 'Create your account to get started'
                    : 'Organize your day, effortlessly',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: p.textMuted),
              ),

              const SizedBox(height: 24),

              // ---------- NEW: Log In / Sign Up switch ----------
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: p.badgeBg,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Row(
                  children: [
                    _tab('Sign In', !isSignUp, p, () {
                      setState(() => isSignUp = false);
                    }),
                    _tab('Sign Up', isSignUp, p, () {
                      setState(() => isSignUp = true);
                    }),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ---------- Fields ----------
              // Full name appears ONLY in Sign Up
              if (isSignUp) ...[
                InputField(
                  palette: p,
                  label: 'FULL NAME',
                  hint: 'Enter your name',
                  icon: Icons.person_outline_rounded,
                  controller: nameController,
                ),
                const SizedBox(height: 16),
              ],

              InputField(
                palette: p,
                label: 'EMAIL ADDRESS',
                hint: 'you@example.com',
                icon: Icons.mail_outline_rounded,
                controller: emailController,
              ),
              const SizedBox(height: 16),

              InputField(
                palette: p,
                label: 'PASSWORD',
                hint: 'Enter your password',
                icon: Icons.lock_outline_rounded,
                isPassword: true,
                hidden: hidePassword,
                onEyeTap: () => setState(() => hidePassword = !hidePassword),
                controller: passwordController,
              ),

              // Confirm password appears ONLY in Sign Up
              if (isSignUp) ...[
                const SizedBox(height: 16),
                InputField(
                  palette: p,
                  label: 'CONFIRM PASSWORD',
                  hint: 'Re-enter your password',
                  icon: Icons.lock_reset_rounded,
                  isPassword: true,
                  hidden: hideConfirm,
                  onEyeTap: () => setState(() => hideConfirm = !hideConfirm),
                  controller: confirmController,
                ),
              ],

              const SizedBox(height: 14),

              // ---------- Row under the fields (different per mode) ----------
              if (isSignUp)
                _checkRow(
                  p,
                  checked: agreeTerms,
                  text: 'I agree to the Terms and Privacy Policy',
                  onTap: () => setState(() => agreeTerms = !agreeTerms),
                )
              else
                Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: forgotPassword,
                      child: Text(
                        'Forgot password?',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: p.primary,
                        ),
                      ),
                    )),

              const SizedBox(height: 20),

              // ---------- Main button ----------
              ElevatedButton(
                onPressed: submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: p.primary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      isSignUp ? 'Create Account' : 'Sign In',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(Icons.arrow_forward_rounded, size: 18),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  // One button of the Log In / Sign Up switch
  Widget _tab(String text, bool selected, AppPalette p, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected ? p.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: selected ? Colors.white : p.textMuted,
            ),
          ),
        ),
      ),
    );
  }

  // A small checkbox + text
  Widget _checkRow(
    AppPalette p, {
    required bool checked,
    required String text,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: checked ? p.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(5),
              border: Border.all(color: p.primary, width: 1.5),
            ),
            child: checked
                ? const Icon(Icons.check, size: 13, color: Colors.white)
                : null,
          ),
          const SizedBox(width: 8),
          Text(text, style: TextStyle(fontSize: 12, color: p.textMuted)),
        ],
      ),
    );
  }
}
