import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';

/// Places a real SIM call. Uses a direct call (CALL_PHONE permission);
/// if the permission is refused it falls back to opening the dialer
/// with the number pre-filled.
class CallService {
  const CallService._();

  static String sanitize(String number) =>
      number.replaceAll(RegExp(r'[^0-9+]'), '');

  static Future<void> call(String rawNumber) async {
    final number = sanitize(rawNumber);
    if (number.isEmpty) {
      _toast('No contact number', 'This kiosk has no contact number.');
      return;
    }

    var status = await Permission.phone.status;
    if (!status.isGranted) status = await Permission.phone.request();

    if (status.isGranted) {
      final ok = await FlutterPhoneDirectCaller.callNumber(number) ?? false;
      if (ok) return;
    }

    // Fallback: open the dialer (needs no permission).
    final uri = Uri(scheme: 'tel', path: number);
    final launched = await launchUrl(uri);
    if (!launched) {
      _toast('Unable to call', 'Could not start a call to $number.');
    } else if (status.isPermanentlyDenied) {
      _toast('Direct call disabled',
          'Enable the Phone permission in Settings to call in one tap.');
    }
  }

  static void _toast(String title, String msg) =>
      Get.snackbar(title, msg, snackPosition: SnackPosition.BOTTOM);
}
