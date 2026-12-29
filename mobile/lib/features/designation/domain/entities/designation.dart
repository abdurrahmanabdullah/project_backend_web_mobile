import 'package:flutterbase/features/department/domain/entities/department.dart';
import 'package:flutterbase/features/user/domain/entities/user.dart';

class Designation {
  final String id;
  final String departmentId;
  final String name;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? deletedAt;

  final List<User>? users;
  final Department? department;

  Designation({
    required this.id,
    required this.departmentId,
    required this.name,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.users,
    this.department,
  });

  factory Designation.fromJson(Map<String, dynamic> json) {
    return Designation(
      id: json['id'] ?? '',
      departmentId: json['department_id'] ?? '',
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
      users: json['users'] != null
          ? (json['users'] as List).map((e) => User.fromJson(e)).toList()
          : null,
      department: json['department'] != null
          ? Department.fromJson(json['department'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'department_id': departmentId,
      'name': name,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'deleted_at': deletedAt,
      'users': users?.map((e) => e.toJson()).toList(),
      'department': department?.toJson(),
    };
  }
}
