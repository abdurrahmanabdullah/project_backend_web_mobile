class DesignationEditDTORequest {
  final String? name;
  final String? departmentId;

  DesignationEditDTORequest({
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
