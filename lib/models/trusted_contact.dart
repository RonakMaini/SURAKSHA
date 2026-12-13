class TrustedContact {
  final String id;
  final String name;
  final String phone; // stored as +91XXXXXXXXXX

  const TrustedContact({
    required this.id,
    required this.name,
    required this.phone,
  });

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'phone': phone};

  factory TrustedContact.fromJson(Map<String, dynamic> j) => TrustedContact(
        id: j['id'] as String,
        name: j['name'] as String,
        phone: j['phone'] as String,
      );
}
