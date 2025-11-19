class VendorModel {
  final int id;
  final String name;
  final String? banner;
  final String? logo;
  final String description;

  VendorModel({
    required this.id,
    required this.name,
    this.banner,
    this.logo,
    required this.description,
  });

  factory VendorModel.fromJson(Map<String, dynamic> json) {
    return VendorModel(
      id: json['id'] as int,
      name: json['name'] as String,
      banner: json['banner'] as String?,
      logo: json['logo'] as String?,
      description: json['description'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'banner': banner,
      'logo': logo,
      'description': description,
    };
  }
}