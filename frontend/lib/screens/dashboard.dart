import 'package:flutter/material.dart';
import 'create_trip.dart';
import 'expense_screen.dart';
import 'summary_screen.dart';

class Dashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("TripSync Dashboard")),
      body: Column(
        children: [
          ElevatedButton(
            child: const Text("Create Trip"),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => CreateTrip()),
            ),
          ),
          ElevatedButton(
            child: const Text("Add Expense"),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ExpenseScreen()),
            ),
          ),
          ElevatedButton(
            child: const Text("Trip Summary"),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => SummaryScreen()),
            ),
          ),
        ],
      ),
    );
  }
}
