import 'package:flutterbase/features/notifications/domain/entities/app_notification.dart';
import 'package:flutterbase/features/status/domain/entities/status.dart';
import 'package:flutterbase/features/user/domain/entities/user.dart';

class LateApplication {
  final String id;
  final String userId;
  final String date;
  final String reason;
  final String statusId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? deletedAt;

  final List<AppNotification>? appNotifications;
  final User? user;
  final Status? status;

  LateApplication({
    required this.id,
    required this.userId,
    required this.date,
    required this.reason,
    required this.statusId,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.appNotifications,
    this.user,
    this.status,
  });

  factory LateApplication.fromJson(Map<String, dynamic> json) {
    return LateApplication(
      id: json['id'] ?? '',
      userId: json['user_id'] ?? '',
      date: json['date'] ?? '',
      reason: json['reason'] ?? '',
      statusId: json['status_id'] ?? '',
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
      deletedAt: json['deleted_at'] != null
          ? DateTime.parse(json['deleted_at'])
          : null,
      appNotifications: json['app_notifications'] != null
          ? (json['app_notifications'] as List)
              .map((e) => AppNotification.fromJson(e))
              .toList()
          : null,
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      status: json['status'] != null ? Status.fromJson(json['status']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'date': date,
      'reason': reason,
      'status_id': statusId,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'deleted_at': deletedAt,
      'app_notifications': appNotifications?.map((e) => e.toJson()).toList(),
      'user': user?.toJson(),
      'status': status?.toJson(),
    };
  }
}
