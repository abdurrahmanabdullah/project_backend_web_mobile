class StatusEditDTORequest {
  final String? name;

  StatusEditDTORequest({
    this.name,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
    };
  }
}
