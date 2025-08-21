import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';

class ReleaseNote {
  Column note(Size size, String currentVersion) {
    TextStyle h1 = TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontSize: size.width * 0.052,
    );
    TextStyle h2 = TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontSize: size.width * 0.038,
    );
    TextStyle text = TextStyle(
      color: Colors.white,
      fontSize: size.width * 0.036,
    );
    TextStyle link = TextStyle(
      color: Colors.white,
      fontSize: size.width * 0.036,
    );

    switch (currentVersion) {
      /*------------------------------------------------------------------------------*/
      /*                                    v1.2.8                                    */
      /*------------------------------------------------------------------------------*/
      case '1.2.8':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('New in v$currentVersion', style: h1),
            SizedBox(height: size.width * 0.03),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  "assets/vector/alarm_clock_icon.svg",
                  height: size.width * 0.07,
                  width: size.width * 0.07,
                ),
                Padding(
                  padding: EdgeInsets.only(left: size.width * 0.016),
                  child: Text('Choose your intivitual alarm sound', style: h2),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.only(
                top: size.width * 0.012,
                left: size.width * 0.02,
              ),
              child: Text(
                'Sound, Volume and Snooze can now be set under the alarm settings.\nPlease delete and re -create active alarms.',
                style: text,
              ),
            ),
            SizedBox(height: size.width * 0.03),
            InkWell(
              child: Text('maya $currentVersion', style: link),
              onTap: () => _launchUrl(
                'https://gitlab.com/morgenfrost/maya/-/releases/v$currentVersion',
              ),
            ),
          ],
        );
      /*------------------------------------------------------------------------------*/
      /*                                    v1.2.9                                    */
      /*------------------------------------------------------------------------------*/
      case '1.2.9':
        return Column(children: []);
      /*------------------------------------------------------------------------------*/
      /*                                    v1.3.0                                    */
      /*------------------------------------------------------------------------------*/
      case '1.3.0':
        return Column(children: []);
      default:
        return Column(children: []);
    }
  }

  Future<void> _launchUrl(String urlString) async {
    Uri url = Uri.parse(urlString);
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }
}
