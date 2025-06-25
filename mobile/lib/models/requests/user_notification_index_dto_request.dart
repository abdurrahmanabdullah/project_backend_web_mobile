class UserNotificationIndexDTORequest {
  final String? page;
  final String? limit;

  UserNotificationIndexDTORequest({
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
