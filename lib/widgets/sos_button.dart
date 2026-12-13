import 'dart:async';
import 'package:material_ui/material_ui.dart';

import '../services/sos_service.dart';
import '../theme/app_theme.dart';

/// Call this from your SOS button's onPressed:
///   onPressed: () => showSosCountdown(context)
Future<void> showSosCountdown(BuildContext context) {
  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => const _SosCountdownDialog(),
  );
}

class _SosCountdownDialog extends StatefulWidget {
  const _SosCountdownDialog();

  @override
  State<_SosCountdownDialog> createState() => _SosCountdownDialogState();
}

class _SosCountdownDialogState extends State<_SosCountdownDialog> {
  int _seconds = 5;
  bool _sending = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_seconds <= 1) {
        t.cancel();
        _send();
      } else {
        setState(() => _seconds--);
      }
    });
  }

  Future<void> _send() async {
    setState(() => _sending = true);
    String msg;
    try {
      final r = await SosService().trigger();
      msg = 'Alert sent to ${r.sent} contact(s).'
          '${r.failed.isNotEmpty ? ' Failed: ${r.failed.join(', ')}.' : ''}'
          '${r.hadLocation ? '' : ' (Location was unavailable.)'}';
    } on NoContactsException {
      msg = 'Add trusted contacts first.';
    } on SmsPermissionException {
      msg = 'SMS permission is required to send the alert.';
    } catch (_) {
      msg = 'Could not send the alert. Please call emergency services.';
    }
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    Navigator.pop(context);
    messenger.showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppTheme.surface,
      title: const Text('Sending SOS'),
      content: _sending
          ? const Row(
              children: [
                CircularProgressIndicator(),
                SizedBox(width: 16),
                Expanded(child: Text('Sending alert...')),
              ],
            )
          : Text('Emergency alert will be sent in $_seconds seconds.'),
      actions: [
        if (!_sending)
          TextButton(
            onPressed: () {
              _timer?.cancel();
              Navigator.pop(context);
            },
            child: const Text('CANCEL'),
          ),
      ],
    );
  }
}