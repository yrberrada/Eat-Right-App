import 'package:flutter/material.dart';

class ErrorPage extends StatelessWidget {
  final String _errorMessage;

  const ErrorPage(this._errorMessage);

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_errorMessage),
          ],
        )
      )
    );
  }
}
