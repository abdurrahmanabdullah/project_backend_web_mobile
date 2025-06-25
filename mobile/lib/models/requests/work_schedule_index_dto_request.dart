class WorkScheduleIndexDTORequest {
  final String? page;
  final String? limit;

  WorkScheduleIndexDTORequest({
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
