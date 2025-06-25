class DesignationCreateDTORequest {
  final String? name;
  final String? departmentId;

  DesignationCreateDTORequest({
    this.name,
    this.departmentId,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'department_id': departmentId,
    };
  }
}
