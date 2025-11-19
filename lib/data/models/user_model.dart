class UserModel {
  final String firstName;
  final String lastName;
  final String email;
  final String? phone;
  final String? gender;
  final String? avatar;
  final String? address;
  final String? city;

  const UserModel({
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phone,
    this.gender,
    this.avatar,
    this.address,
    this.city,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'],
      gender: json['gender'],
      avatar: json['avatar'],
      address: json['address'],
      city: json['city'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'phone': phone,
      'gender': gender,
      'avatar': avatar,
      'address': address,
      'city': city,
    };
  }

  UserModel copyWith({
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    String? gender,
    String? avatar,
    String? address,
    String? city,
  }) {
    return UserModel(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      gender: gender ?? this.gender,
      avatar: avatar ?? this.avatar,
      address: address ?? this.address,
      city: city ?? this.city,
    );
  }
}


