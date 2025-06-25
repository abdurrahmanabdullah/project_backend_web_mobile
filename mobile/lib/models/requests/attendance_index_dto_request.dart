class AttendanceIndexDTORequest {
  final String? page;
  final String? limit;

  AttendanceIndexDTORequest({
    this.page,
    this.limit,
  });

  Map<String, dynamic> toJson() {
    return {
      'page': page,
      'limit': limit,
    };
  }
}
