class DepartmentCreateDTORequest {
  final String? name;

  DepartmentCreateDTORequest({
    this.name,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
    };
  }
}
