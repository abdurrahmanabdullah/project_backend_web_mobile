class DesignationIndexDTORequest {
  final String? page;
  final String? limit;

  DesignationIndexDTORequest({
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
