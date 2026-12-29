import 'package:flutterbase/features/user/domain/entities/user.dart';

class DailyAttendance {
  final String id;
  final String userId;
  final String date;
  final String status;
  final String? checkInTime;
  final String? checkOutTime;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? deletedAt;

  final User? user;

  DailyAttendance({
    required this.id,
    required this.userId,
    required this.date,
    required this.status,
    this.checkInTime,
    this.checkOutTime,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.user,
  });

  factory DailyAttendance.fromJson(Map<String, dynamic> json) {
    return DailyAttendance(
      id: json['id'] ?? '',
      userId: json['user_id'] ?? '',
      date: json['date'] ?? '',
      status: json['status'] ?? '',
      checkInTime: json['check_in_time'],
      checkOutTime: json['check_out_time'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
      deletedAt: json['deleted_at'] != null
          ? DateTime.parse(json['deleted_at'])
          : null,
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'date': date,
      'status': status,
      'check_in_time': checkInTime,
      'check_out_time': checkOutTime,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'deleted_at': deletedAt,
      'user': user?.toJson(),
    };
  }
}
