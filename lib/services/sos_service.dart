import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'trusted_contacts_service.dart';

class SosResult {
  final int sent;
  final List<String> failed;
  final bool hadLocation;
  SosResult(this.sent, this.failed, this.hadLocation);
}

class NoContactsException implements Exception {}

class SmsPermissionException implements Exception {}

class SosService {
  // Talks to our own Kotlin code in MainActivity.kt
  static const MethodChannel _channel = MethodChannel('suraksha/sms');

  Future<Position?> _getLocation() async {
    var perm = await Geolocator.checkPermission();
    if (perm == LocationPermission.denied) {
      perm = await Geolocator.requestPermission();
    }
    if (perm == LocationPermission.denied ||
        perm == LocationPermission.deniedForever) {
      return null;
    }
    try {
      return await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 8),
        ),
      );
    } catch (_) {
      return Geolocator.getLastKnownPosition(); // fallback
    }
  }

  Future<SosResult> trigger() async {
    final contacts = await TrustedContactsService().load();
    if (contacts.isEmpty) throw NoContactsException();

    final status = await Permission.sms.request();
    if (!status.isGranted) throw SmsPermissionException();

    final pos = await _getLocation();
    final user = FirebaseAuth.instance.currentUser;
    final who = (user?.displayName?.isNotEmpty ?? false)
        ? user!.displayName!
        : 'A Suraksha user';

    // No emoji on purpose: emoji reduces the SMS length limit
    final where = pos == null
        ? 'Location unavailable.'
        : 'My location: https://maps.google.com/?q=${pos.latitude},${pos.longitude}';
    final message = 'EMERGENCY! $who needs help. $where - Sent via Suraksha.';

    int sent = 0;
    final failed = <String>[];
    for (final c in contacts) {
      try {
        await _channel.invokeMethod('sendSms', {
          'to': c.phone,
          'message': message,
        });
        sent++;
      } catch (_) {
        failed.add(c.name);
      }
    }
    return SosResult(sent, failed, pos != null);
  }
}