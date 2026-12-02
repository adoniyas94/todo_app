import 'package:flutter/material.dart';
import '../theme/app_palette.dart';
import 'login_screen.dart';
import '../models/user_data.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const p = oceanSkyLight;

    return Scaffold(
      backgroundColor: p.screenBg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ---------- Top bar: back arrow + title ----------
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context), // go back
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: p.badgeBg,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.arrow_back_rounded,
                        size: 18,
                        color: p.textMain,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'PROFILE',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.8,
                      color: p.textMain,
                    ),
                  ),
                  const Spacer(),
                  const SizedBox(width: 38), // keeps the title centered
                ],
              ),

              const SizedBox(height: 20),

              // ---------- Profile card ----------
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: p.cardBg,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: p.cardBorder),
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 34,
                      backgroundColor: p.primary,
                      child: Text(
                        userInitials,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: p.textMain,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      userName,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: p.textMain,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      userEmail,
                      style: TextStyle(fontSize: 12, color: p.textMuted),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ---------- Sign out ----------
              OutlinedButton.icon(
                onPressed: () async {
                  await FirebaseAuth.instance.signOut(); // sign out of Firebase
                  resetUser();
                  if (!context.mounted) return; // stop if the screen is gone
                  // go to the login screen and remove all screens behind it
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const LoginScreen()),
                    (route) => false,
                  );
                },
                icon:
                    const Icon(Icons.logout_rounded, color: Color(0xFFE5484D)),
                label: const Text(
                  'Sign Out',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: Color(0xFFE5484D),
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  backgroundColor: p.cardBg,
                  side: BorderSide(color: p.cardBorder),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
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
