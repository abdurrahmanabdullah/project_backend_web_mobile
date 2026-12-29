import 'package:flutterbase/features/attendance/domain/entities/daily_attendance.dart';
import 'package:flutterbase/features/department/domain/entities/department.dart';
import 'package:flutterbase/features/designation/domain/entities/designation.dart';
import 'package:flutterbase/features/late_application/domain/entities/late_application.dart';
import 'package:flutterbase/features/notifications/domain/entities/app_notification.dart';
import 'package:flutterbase/features/work_schedule/domain/entities/work_schedule.dart';

class User {
  final String id;
  final String name;
  final String? firstName;
  final String? lastName;
  final String username;
  final String email;
  final String phone;
  final String? password;
  final String role;
  final String? image;
  final String? bio;
  final bool isActive;
  final bool emailVerified;
  final DateTime? emailVerifiedAt;
  final String? emailVerificationToken;
  final String? resetPasswordToken;
  final String? refreshToken;
  final String? countryCode;
  final String? language;
  final String? timezone;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String? workScheduleId;

  final List<DailyAttendance>? dailyAttendances;
  final List<LateApplication>? lateApplications;
  final List<AppNotification>? appNotifications;
  final Department? department;
  final Designation? designation;
  final WorkSchedule? workSchedule;

  User({
    required this.id,
    required this.name,
    this.firstName,
    this.lastName,
    required this.username,
    required this.email,
    required this.phone,
    this.password,
    required this.role,
    this.image,
    this.bio,
    required this.isActive,
    required this.emailVerified,
    this.emailVerifiedAt,
    this.emailVerificationToken,
    this.resetPasswordToken,
    this.refreshToken,
    this.countryCode,
    this.language,
    this.timezone,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    this.workScheduleId,
    this.dailyAttendances,
    this.lateApplications,
    this.appNotifications,
    this.department,
    this.designation,
    this.workSchedule,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      firstName: json['first_name'],
      lastName: json['last_name'],
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      password: json['password'],
      role: json['role'] ?? '',
      image: json['image'],
      bio: json['bio'],
      isActive: json['is_active'] ?? true,
      emailVerified: json['email_verified'] ?? true,
      emailVerifiedAt: json['email_verified_at'] != null
          ? DateTime.parse(json['email_verified_at'])
          : null,
      emailVerificationToken: json['email_verification_token'],
      resetPasswordToken: json['reset_password_token'],
      refreshToken: json['refresh_token'],
      countryCode: json['country_code'],
      language: json['language'],
      timezone: json['timezone'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : DateTime.now(),
      deletedAt: json['deleted_at'] != null
          ? DateTime.parse(json['deleted_at'])
          : null,
      workScheduleId: json['work_schedule_id'],
      dailyAttendances: json['daily_attendances'] != null
          ? (json['daily_attendances'] as List)
              .map((e) => DailyAttendance.fromJson(e))
              .toList()
          : null,
      lateApplications: json['late_applications'] != null
          ? (json['late_applications'] as List)
              .map((e) => LateApplication.fromJson(e))
              .toList()
          : null,
      appNotifications: json['app_notifications'] != null
          ? (json['app_notifications'] as List)
              .map((e) => AppNotification.fromJson(e))
              .toList()
          : null,
      department: json['department'] != null
          ? Department.fromJson(json['department'])
          : null,
      designation: json['designation'] != null
          ? Designation.fromJson(json['designation'])
          : null,
      workSchedule: json['work_schedule'] != null
          ? WorkSchedule.fromJson(json['work_schedule'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'first_name': firstName,
      'last_name': lastName,
      'username': username,
      'email': email,
      'phone': phone,
      'password': password,
      'role': role,
      'image': image,
      'bio': bio,
      'is_active': isActive,
      'email_verified': emailVerified,
      'email_verified_at': emailVerifiedAt,
      'email_verification_token': emailVerificationToken,
      'reset_password_token': resetPasswordToken,
      'refresh_token': refreshToken,
      'country_code': countryCode,
      'language': language,
      'timezone': timezone,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'deleted_at': deletedAt,
      'work_schedule_id': workScheduleId,
      'daily_attendances': dailyAttendances?.map((e) => e.toJson()).toList(),
      'late_applications': lateApplications?.map((e) => e.toJson()).toList(),
      'app_notifications': appNotifications?.map((e) => e.toJson()).toList(),
      'department': department?.toJson(),
      'designation': designation?.toJson(),
      'work_schedule': workSchedule?.toJson(),
    };
  }
}
