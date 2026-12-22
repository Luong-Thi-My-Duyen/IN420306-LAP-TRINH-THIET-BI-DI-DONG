import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/user_service.dart';
import 'login_screen.dart';
import 'profile_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final service = UserService();
    return StreamBuilder(
      stream: service.authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        final authUser = snapshot.data;
        if (authUser == null) {
          return const LoginScreen();
        }
        return StreamBuilder<AppUser?>(
          stream: service.watchUser(authUser.uid),
          builder: (context, userSnap) {
            if (userSnap.connectionState == ConnectionState.waiting) {
              return const Scaffold(body: Center(child: CircularProgressIndicator()));
            }
            final user = userSnap.data ??
                AppUser(
                  uid: authUser.uid,
                  email: authUser.email ?? '',
                  fullName: 'Người dùng',
                  role: 'user',
                );
            return ProfileScreen(user: user);
          },
        );
      },
    );
  }
}