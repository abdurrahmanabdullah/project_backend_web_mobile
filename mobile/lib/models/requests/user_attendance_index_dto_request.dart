class UserAttendanceIndexDTORequest {
  final String? page;
  final String? limit;

  UserAttendanceIndexDTORequest({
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
