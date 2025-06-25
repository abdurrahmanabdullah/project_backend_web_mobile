class UserApplyLateDTORequest {
  final String? date;
  final String? reason;

  UserApplyLateDTORequest({
    this.date,
    this.reason,
  });

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'reason': reason,
    };
  }
}
