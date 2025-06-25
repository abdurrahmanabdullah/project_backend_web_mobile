class StatusCreateDTORequest {
  final String? name;

  StatusCreateDTORequest({
    this.name,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
    };
  }
}
