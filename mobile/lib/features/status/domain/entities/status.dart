import 'package:flutterbase/features/late_application/domain/entities/late_application.dart';

class Status {
  final String id;
  final String name;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  final List<LateApplication>? lateApplications;

  Status({
    required this.id,
    required this.name,
    this.createdAt,
    this.updatedAt,
    this.lateApplications,
  });

  factory Status.fromJson(Map<String, dynamic> json) {
    return Status(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
      lateApplications: json['late_applications'] != null
          ? (json['late_applications'] as List)
              .map((e) => LateApplication.fromJson(e))
              .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'late_applications': lateApplications?.map((e) => e.toJson()).toList(),
    };
  }
}
