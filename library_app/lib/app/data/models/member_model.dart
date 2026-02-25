class Member {
  String? id;
  String name;
  String email;
  String phone;
  bool active;
  String role;

  Member({
    this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.active = true,
    this.role = 'member',
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'active': active,
      'role': role,
    };
  }

  factory Member.fromMap(Map<String, dynamic> map, String id) {
    return Member(
      id: id,
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      active: map['active'] ?? true,
      role: map['role'] ?? 'member',
    );
  }
}
