import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/trusted_contact.dart';

class TrustedContactsService {
  static const int maxContacts = 10;
  final _storage = const FlutterSecureStorage();

  // Separate list for every logged-in user
  String get _key =>
      'trusted_contacts_${FirebaseAuth.instance.currentUser?.uid ?? 'guest'}';

  Future<List<TrustedContact>> load() async {
    final raw = await _storage.read(key: _key);
    if (raw == null) return [];
    return (jsonDecode(raw) as List)
        .map((e) => TrustedContact.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> _save(List<TrustedContact> list) => _storage.write(
        key: _key,
        value: jsonEncode(list.map((c) => c.toJson()).toList()),
      );

  static String normalize(String input) {
    var d = input.replaceAll(RegExp(r'[^\d+]'), '');
    if (!d.startsWith('+')) {
      if (d.length == 10) {
        d = '+91$d';
      } else if (d.length == 11 && d.startsWith('0')) {
        d = '+91${d.substring(1)}';
      } else if (d.length == 12 && d.startsWith('91')) {
        d = '+$d';
      }
    }
    return d;
  }

  static bool isValid(String normalized) =>
      RegExp(r'^\+\d{10,15}$').hasMatch(normalized);

  /// Returns an error message, or null if added successfully.
  Future<String?> add(String name, String phone) async {
    final list = await load();
    if (list.length >= maxContacts) {
      return 'You can add up to $maxContacts trusted contacts only.';
    }
    if (name.trim().isEmpty) return 'Please enter a name.';
    final number = normalize(phone);
    if (!isValid(number)) return 'Please enter a valid phone number.';
    if (list.any((c) => c.phone == number)) {
      return 'This number is already added.';
    }
    list.add(TrustedContact(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: name.trim(),
      phone: number,
    ));
    await _save(list);
    return null;
  }

  Future<void> remove(String id) async {
    final list = await load();
    list.removeWhere((c) => c.id == id);
    await _save(list);
  }
}
