class ResultModel {
  final int? id;
  final String type; // 'ocr', 'barcode', 'label'
  final String title;
  final String content;
  final String? imagePath;
  final DateTime createdAt;

  ResultModel({
    this.id,
    required this.type,
    required this.title,
    required this.content,
    this.imagePath,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'type': type,
        'title': title,
        'content': content,
        'imagePath': imagePath,
        'createdAt': createdAt.toIso8601String(),
      };

  factory ResultModel.fromMap(Map<String, dynamic> map) => ResultModel(
        id: map['id'],
        type: map['type'],
        title: map['title'],
        content: map['content'],
        imagePath: map['imagePath'],
        createdAt: DateTime.parse(map['createdAt']),
      );

  String get typeIcon {
    switch (type) {
      case 'ocr':
        return '📝';
      case 'barcode':
        return '📊';
      case 'label':
        return '🏷️';
      default:
        return '🔍';
    }
  }

  String get typeName {
    switch (type) {
      case 'ocr':
        return 'OCR / Texte';
      case 'barcode':
        return 'Code-barres';
      case 'label':
        return 'Étiquetage';
      default:
        return 'Inconnu';
    }
  }
}
