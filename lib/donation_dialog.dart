import 'package:flutter/material.dart';

import '../helper/launch.dart';

void showDonationDialog(BuildContext context, Color mainColor) {
  const double iconSize = 43;
  const double iconPadding = 5;
  const double borderWidth = 1;
  showDialog(
    context: context,
    builder: (BuildContext context) {
      final bool isDarkBackground =
          ThemeData.estimateBrightnessForColor(mainColor) == Brightness.dark;
      final Color textColor = isDarkBackground ? Colors.white : Colors.black87;

      Widget donationTile({
        required String iconPath,
        required String label,
        required String url,
      }) {
        return ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          leading: Container(
            height: iconSize,
            width: iconSize,
            padding: const EdgeInsets.all(iconPadding),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: mainColor.withValues(alpha: 0.5),
              border: Border.all(color: Colors.white, width: borderWidth),
            ),
            child: Image.asset(iconPath),
          ),
          title: Text(label, style: TextStyle(color: textColor)),
          onTap: () {
            Launch.url(url);
          },
        );
      }

      return AlertDialog(
        backgroundColor: Color.lerp(mainColor, Colors.black, 0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Center(
          child: Text(
            'Support me',
            style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            donationTile(
              iconPath: 'assets/images/icons/kofi.png',
              label: 'Ko-fi',
              url: 'https://ko-fi.com/morgenfrost',
            ),
            donationTile(
              iconPath: 'assets/images/icons/buy-me-a-coffee.png',
              label: 'Buy me a coffee',
              url: 'https://buymeacoffee.com/morgenfrost',
            ),
            donationTile(
              iconPath: 'assets/images/icons/patreon.png',
              label: 'Patreon',
              url: 'https://www.patreon.com/c/morgenfrost',
            ),
            donationTile(
              iconPath: 'assets/images/icons/liberapay.png',
              label: 'LiberaPay',
              url: 'https://de.liberapay.com/morgenfrost',
            ),
            donationTile(
              iconPath: 'assets/images/icons/paypal.png',
              label: 'PayPal',
              url: 'https://www.paypal.com/donate/?hosted_button_id=L4F6W8ATK42K2',
            ),
          ],
        ),
      );
    },
  );
}
