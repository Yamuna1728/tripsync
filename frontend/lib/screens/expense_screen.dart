import 'package:flutter/material.dart';
import '../db/database_helper.dart';

class ExpenseScreen extends StatelessWidget {
  final amountController = TextEditingController();
  final noteController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Expense")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: amountController, decoration: const InputDecoration(labelText: "Amount")),
            TextField(controller: noteController, decoration: const InputDecoration(labelText: "Note")),
            ElevatedButton(
              child: const Text("Save"),
              onPressed: () async {
                final db = await DatabaseHelper.instance.database;
                await db.insert('expenses', {
                  'tripId': 1,
                  'amount': double.parse(amountController.text),
                  'note': noteController.text,
                });
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
