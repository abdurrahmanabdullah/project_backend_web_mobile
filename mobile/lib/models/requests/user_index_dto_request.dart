class UserIndexDTORequest {
  final String? page;
  final String? limit;
  final String? search;

  UserIndexDTORequest({
    this.page,
    this.limit,
    this.search,
  });

  Map<String, dynamic> toJson() {
    return {
      'page': page,
      'limit': limit,
      'search': search,
    };
  }
}
