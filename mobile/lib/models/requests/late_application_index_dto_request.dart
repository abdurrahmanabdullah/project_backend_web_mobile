class LateApplicationIndexDTORequest {
  final String? page;
  final String? limit;

  LateApplicationIndexDTORequest({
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
