import 'package:firebase_auth/firebase_auth.dart' hide EmailAuthProvider;
import 'package:firebase_ui_auth/firebase_ui_auth.dart';
import 'package:firebase_ui_oauth_google/firebase_ui_oauth_google.dart';
import 'package:flutter/material.dart';

class AuthView extends StatelessWidget {
  final Widget nextPage;

  const AuthView({super.key, required this.nextPage});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if(!snapshot.hasData) {
          return SignInScreen(
            providers: [
              EmailAuthProvider(),
              GoogleProvider(clientId: "1057723050712-smjq01vg1vnnmku380rcakgcdm0vdit6.apps.googleusercontent.com"),
            ],
          );
        }
        return nextPage;
      }
    );
  }
}
