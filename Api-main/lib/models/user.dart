class User{
  final String id;
  final String name;
  final String email; 
  final String phone;
  final String website;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.website,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json['id'] ?? '',
    name: json['name'] ?? '',
    email: json['flight_number']?.toString() ?? '',
    phone: json['date_local'] ?? '',
    website: json['success']?.toString() ?? 'null',
  );

  Map<String, dynamic> toJson () => {
    'name': name,
    'email': email,
    'phone': phone,
    'website': website
  };
}