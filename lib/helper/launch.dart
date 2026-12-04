import 'package:url_launcher/url_launcher.dart';

class Launch {
  static Future<void> url(String urlString) async {
    Uri url = Uri.parse(urlString);
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }
}
