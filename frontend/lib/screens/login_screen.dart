import 'package:flutter/material.dart';
import 'dashboard.dart';

class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          child: const Text("Enter TripSync"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => Dashboard()),
            );
          },
        ),
      ),
    );
  }
}
