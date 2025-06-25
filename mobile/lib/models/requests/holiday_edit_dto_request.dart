class HolidayEditDTORequest {
  final String? name;
  final String? date;

  HolidayEditDTORequest({
    this.name,
    this.date,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'date': date,
    };
  }
}
