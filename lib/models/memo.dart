class Memo {
  final String? id;              // nullable
  final String title;
  final String? content;
  final DateTime updatedAt;

  Memo({
    this.id,
    required this.title,
    this.content,
    required this.updatedAt,
  });

  factory Memo.fromJson(Map<String, dynamic> json) {
    return Memo(
      id: json['id'] as String?,
      title: json['title'] as String,
      content: json['content'] as String?,
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toInsertJson() {
    return {
      'title': title,
      'content': content,
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  Map<String, dynamic> toUpdateJson() {
    return {
      'title': title,
      'content': content,
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}