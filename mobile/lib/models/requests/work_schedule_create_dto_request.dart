class WorkScheduleCreateDTORequest {
  final String? name;
  final String? startTime;
  final String? endTime;
  final String? breakDurationMinutes;

  WorkScheduleCreateDTORequest({
    this.name,
    this.startTime,
    this.endTime,
    this.breakDurationMinutes,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'start_time': startTime,
      'end_time': endTime,
      'break_duration_minutes': breakDurationMinutes,
    };
  }
}
