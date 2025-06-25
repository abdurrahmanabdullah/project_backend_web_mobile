class UserLateApplicationIndexDTORequest {
  final String? page;
  final String? limit;

  UserLateApplicationIndexDTORequest({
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
