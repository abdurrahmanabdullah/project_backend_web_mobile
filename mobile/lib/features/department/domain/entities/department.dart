import 'package:flutterbase/features/designation/domain/entities/designation.dart';
import 'package:flutterbase/features/user/domain/entities/user.dart';

class Department {
  final String id;
  final String name;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? deletedAt;

  final List<Designation>? designations;
  final List<User>? users;

  Department({
    required this.id,
    required this.name,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.designations,
    this.users,
  });

  factory Department.fromJson(Map<String, dynamic> json) {
    return Department(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
      deletedAt: json['deleted_at'] != null
          ? DateTime.parse(json['deleted_at'])
          : null,
      designations: json['designations'] != null
          ? (json['designations'] as List)
              .map((e) => Designation.fromJson(e))
              .toList()
          : null,
      users: json['users'] != null
          ? (json['users'] as List).map((e) => User.fromJson(e)).toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'deleted_at': deletedAt,
      'designations': designations?.map((e) => e.toJson()).toList(),
      'users': users?.map((e) => e.toJson()).toList(),
    };
  }
}
