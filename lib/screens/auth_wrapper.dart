import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:rent_app/screens/home_screen.dart';
import 'package:rent_app/screens/rent_screen.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    // نستخدم StreamBuilder لمراقبة حالة تسجيل الدخول
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // لسه بيشيّك على الحالة
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // لو المستخدم مسجل دخول بالفعل
        if (snapshot.hasData) {
          return const RentScreen();
        }

        // لو مش مسجل دخول
        return const HomeScreen();
      },
    );
  }
}
