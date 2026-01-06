class Trip {
  final int? id;
  final String title;
  final String createdAt;

  Trip({this.id, required this.title, required this.createdAt});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'createdAt': createdAt,
    };
  }
}
