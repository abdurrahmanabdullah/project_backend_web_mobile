class Setting {
  final String id;
  final String siteName;
  final String? siteDescription;
  final String? siteLogo;
  final String? siteFavicon;
  final String? contactEmail;
  final String? contactPhone;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Setting({
    required this.id,
    required this.siteName,
    this.siteDescription,
    this.siteLogo,
    this.siteFavicon,
    this.contactEmail,
    this.contactPhone,
    this.createdAt,
    this.updatedAt,
  });

  factory Setting.fromJson(Map<String, dynamic> json) {
    return Setting(
      id: json['id'] ?? '',
      siteName: json['site_name'] ?? '',
      siteDescription: json['site_description'],
      siteLogo: json['site_logo'],
      siteFavicon: json['site_favicon'],
      contactEmail: json['contact_email'],
      contactPhone: json['contact_phone'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'site_name': siteName,
      'site_description': siteDescription,
      'site_logo': siteLogo,
      'site_favicon': siteFavicon,
      'contact_email': contactEmail,
      'contact_phone': contactPhone,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
