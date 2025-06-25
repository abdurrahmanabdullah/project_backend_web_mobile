class UserProfileUpdateDTORequest {
  final String? name;
  final String? email;
  final String? phone;
  final String? image;

  UserProfileUpdateDTORequest({
    this.name,
    this.email,
    this.phone,
    this.image,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'image': image,
    };
  }
}
