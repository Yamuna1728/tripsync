import 'package:flutter/material.dart';
import '../db/database_helper.dart';

class SummaryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Trip Summary")),
      body: FutureBuilder(
        future: DatabaseHelper.instance.database,
        builder: (context, snapshot) {
          return const Center(
            child: Text("AI Summary: Trip completed successfully."),
          );
        },
      ),
    );
  }
}
