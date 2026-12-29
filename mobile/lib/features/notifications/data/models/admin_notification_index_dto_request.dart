class AdminNotificationIndexDTORequest {
  final String? page;
  final String? limit;

  AdminNotificationIndexDTORequest({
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
