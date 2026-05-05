import '../../domain/entities/sample_entity.dart';

class SampleModel {
  final String id;
  final String title;
  final String description;
  final String createdAt;

  const SampleModel({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
  });

  factory SampleModel.fromJson(Map<String, dynamic> json) => SampleModel(
        id: json['id'] as String,
        title: json['title'] as String,
        description: json['description'] as String,
        createdAt: json['created_at'] as String? ?? json['createdAt'] as String,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'created_at': createdAt,
      };

  SampleEntity toEntity() => SampleEntity(
        id: id,
        title: title,
        description: description,
        createdAt: DateTime.tryParse(createdAt) ?? DateTime.now(),
      );

  static SampleModel fromEntity(SampleEntity entity) => SampleModel(
        id: entity.id,
        title: entity.title,
        description: entity.description,
        createdAt: entity.createdAt.toIso8601String(),
      );
}