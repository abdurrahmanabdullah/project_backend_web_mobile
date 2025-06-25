class DepartmentIndexDTORequest {
  final String? page;
  final String? limit;

  DepartmentIndexDTORequest({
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
