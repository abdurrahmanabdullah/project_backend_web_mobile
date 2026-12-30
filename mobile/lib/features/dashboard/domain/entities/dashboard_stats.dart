import 'package:flutterbase/features/late_application/domain/entities/late_application.dart';

/// The numbers on a dashboard: everyone's for an admin, your own for an employee.
class DashboardStats {
  final int employees;
  final int attendances;
  final int present;
  final int late;
  final int absent;
  final int applications;
  final int approved;
  final int pending;
  final int rejected;
  final int cancelled;
  final List<LateApplication> recentApplications;

  const DashboardStats({
    this.employees = 0,
    this.attendances = 0,
    this.present = 0,
    this.late = 0,
    this.absent = 0,
    this.applications = 0,
    this.approved = 0,
    this.pending = 0,
    this.rejected = 0,
    this.cancelled = 0,
    this.recentApplications = const [],
  });

  factory DashboardStats.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic> attendances = json['attendances'];
    final Map<String, dynamic> applications = json['applications'];
    return DashboardStats(
      employees: json['userCount'] ?? 0,
      attendances: attendances['total'],
      present: attendances['present'],
      late: attendances['late'],
      absent: attendances['absent'],
      applications: applications['total'],
      approved: applications['approved'],
      pending: applications['pending'],
      rejected: applications['rejected'],
      cancelled: applications['cancelled'],
      recentApplications: (json['recentApplications'] as List)
          .map((e) => LateApplication.fromJson(e))
          .toList(),
    );
  }

  /// Someone who came late was still present.
  int get presentRate => percent(present + late, attendances);

  static int percent(int part, int total) =>
      total == 0 ? 0 : (part / total * 100).round();
}
