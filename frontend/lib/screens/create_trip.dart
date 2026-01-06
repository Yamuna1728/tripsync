import 'package:flutter/material.dart';
import '../db/database_helper.dart';

class CreateTrip extends StatelessWidget {
  final TextEditingController titleController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create Trip")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: titleController, decoration: const InputDecoration(labelText: "Trip Name")),
            ElevatedButton(
              child: const Text("Save Trip"),
              onPressed: () async {
                final db = await DatabaseHelper.instance.database;
                await db.insert('trips', {
                  'title': titleController.text,
                  'createdAt': DateTime.now().toString()
                });
                Navigator.pop(context);
              },
            )
          ],
        ),
      ),
    );
  }
}
