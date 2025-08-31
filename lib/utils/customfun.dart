import 'package:sarasari_saokat/constants/urls.dart';
import 'package:whatsapp_unilink/whatsapp_unilink.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> openWhatsApp({ required String message}) async {
  final phone = Appurls.whatsappphone;
  final link = WhatsAppUnilink(
    phoneNumber: phone,
    text: message,
  );

  if (!await launchUrl(link.asUri(), mode: LaunchMode.externalApplication)) {
    throw Exception('Could not open WhatsApp');
  }
}


