class Expense {
  final int? id;
  final int tripId;
  final double amount;
  final String note;

  Expense({
    this.id,
    required this.tripId,
    required this.amount,
    required this.note,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'tripId': tripId,
      'amount': amount,
      'note': note,
    };
  }
}
