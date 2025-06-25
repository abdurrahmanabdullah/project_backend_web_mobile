class HolidayCreateDTORequest {
  final String? name;
  final String? date;

  HolidayCreateDTORequest({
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
