import 'package:flutterbase/features/late_application/domain/entities/late_application.dart';
import 'package:flutterbase/features/user/domain/entities/user.dart';

class AppNotification {
  final String id;
  final String userId;
  final String? lateApplicationId;
  final String title;
  final String message;
  final String type;
  final String isRead;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  final User? user;
  final LateApplication? lateApplication;

  AppNotification({
    required this.id,
    required this.userId,
    this.lateApplicationId,
    required this.title,
    required this.message,
    required this.type,
    required this.isRead,
    this.createdAt,
    this.updatedAt,
    this.user,
    this.lateApplication,
  });

  factory AppNotification.fromJson(Map<String, dynamic> json) {
    return AppNotification(
      id: json['id'] ?? '',
      userId: json['user_id'] ?? '',
      lateApplicationId: json['late_application_id'],
      title: json['title'] ?? '',
      message: json['message'] ?? '',
      type: json['type'] ?? '',
      isRead: json['is_read'] ?? '',
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      lateApplication: json['late_application'] != null
          ? LateApplication.fromJson(json['late_application'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'late_application_id': lateApplicationId,
      'title': title,
      'message': message,
      'type': type,
      'is_read': isRead,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'user': user?.toJson(),
      'late_application': lateApplication?.toJson(),
    };
  }
}
