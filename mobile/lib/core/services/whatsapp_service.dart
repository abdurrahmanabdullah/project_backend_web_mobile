import 'package:flutter/services.dart';

/// Opens a WhatsApp chat with the message already typed. It is free, but
/// WhatsApp leaves the last step, tapping Send, to the person.
class WhatsAppService {
  static const channel = MethodChannel('white_plus_plus/links');

  /// [mobile] is a Bangladeshi number, such as 01712345678.
  static Uri link(String mobile, String message) {
    final digits = mobile.replaceAll(RegExp(r'\D'), '');
    final number = digits.startsWith('0') ? '88$digits' : digits;
    return Uri.parse(
        'https://wa.me/$number?text=${Uri.encodeComponent(message)}');
  }

  /// False when the phone could not open it.
  static Future<bool> open(String mobile, String message) async {
    try {
      return await channel.invokeMethod<bool>(
              'open', link(mobile, message).toString()) ??
          false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false; // Only built for Android
    }
  }
}
