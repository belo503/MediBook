class Doctor {
  const Doctor({
    required this.id,
    required this.name,
    required this.city,
    required this.phone,
    this.email,
    this.website,
  });

  final int id;
  final String name;
  final String city;
  final String phone;
  final String? email;
  final String? website;

  factory Doctor.fromJson(Map<String, dynamic> json) {
    String c = '';
    if (json['address'] is Map && json['address']['city'] != null) {
      c = json['address']['city'].toString();
    } else if (json['city'] != null) {
      c = json['city'].toString();
    }
    return Doctor(
      id: json['id'] is int ? json['id'] : int.parse(json['id'].toString()),
      name: json['name']?.toString() ?? '',
      city: c,
      phone: json['phone']?.toString() ?? '',
      email: json['email']?.toString(),
      website: json['website']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'city': city,
    'phone': phone,
    'email': email,
    'website': website,
  };
}

