import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

/// Opens WhatsApp with a message, or falls back to SMS if WhatsApp is not available.
/// [number] should be in international format for WhatsApp (e.g., 923001234567).
/// [title] is optional and will be included in the message if provided.
Future<void> openSmsOrWhatsapp(String number, {String? title}) async {
  if (number.trim().isEmpty) {
    Get.snackbar('Error', 'No phone number available');
    return;
  }
  final message = title != null && title.isNotEmpty
      ? 'Hi, I am interested in $title'
      : 'Hi, I am interested in your service';
  final whatsappUrl = 'https://wa.me/$number?text=${Uri.encodeComponent(message)}';
  try {
    final canLaunchWhatsapp = await canLaunchUrl(Uri.parse(whatsappUrl));
    if (canLaunchWhatsapp) {
      final launched = await launchUrl(Uri.parse(whatsappUrl), mode: LaunchMode.externalApplication);
      if (launched) return;
    }
  } catch (_) {}
  final smsUri = Uri(
    scheme: 'sms',
    path: number,
    queryParameters: {'body': message},
  );
  final launched = await launchUrl(smsUri, mode: LaunchMode.externalApplication);
  if (!launched) {
    Get.snackbar('Error', 'Could not open messages');
  }
}
