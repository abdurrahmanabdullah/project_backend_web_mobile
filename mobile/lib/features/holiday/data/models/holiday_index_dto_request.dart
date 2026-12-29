class HolidayIndexDTORequest {
  final String? page;
  final String? limit;

  HolidayIndexDTORequest({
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
