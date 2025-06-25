class SettingsDTORequest {
  final String? siteName;
  final String? siteDescription;
  final String? siteLogo;
  final String? siteFavicon;
  final String? contactEmail;
  final String? contactPhone;

  SettingsDTORequest({
    this.siteName,
    this.siteDescription,
    this.siteLogo,
    this.siteFavicon,
    this.contactEmail,
    this.contactPhone,
  });

  Map<String, dynamic> toJson() {
    return {
      'site_name': siteName,
      'site_description': siteDescription,
      'site_logo': siteLogo,
      'site_favicon': siteFavicon,
      'contact_email': contactEmail,
      'contact_phone': contactPhone,
    };
  }
}
