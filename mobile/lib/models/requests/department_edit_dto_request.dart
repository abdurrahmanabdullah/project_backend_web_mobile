class DepartmentEditDTORequest {
  final String? name;

  DepartmentEditDTORequest({
    this.name,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
    };
  }
}
