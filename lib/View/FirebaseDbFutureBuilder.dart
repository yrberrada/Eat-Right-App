import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class FirebaseDbFutureBuilder extends StatelessWidget {
  const FirebaseDbFutureBuilder({super.key, required this.homePage});

  final Widget homePage;
  // final Widget loadPage;
  // final Widget errorPage;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: Firebase.initializeApp(),
        builder: (context, snapshot) {
          /* Log that the connection has failed if an error came up. */
          /* TODO: Return an error page? */
          if(snapshot.hasError) {
            print("Failed to connect to database");
          }

          /* If done, return our home page. */
          if(snapshot.connectionState == ConnectionState.done) {
            return homePage;
          }

          /* Return loading page. */
          /* TODO: Impl actual loading page and take it as a param. */
          return MaterialApp();
        }
    );
  }
}
