class StatusIndexDTORequest {
  final String? page;
  final String? limit;

  StatusIndexDTORequest({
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
