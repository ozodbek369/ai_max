import 'package:flutter/material.dart';

/// Helpers – ilova bo‘ylab qayta ishlatiladigan umumiy yordamchi funksiyalar.
/// Real AI ilovada foydalanuvchi experience uchun loading, snackbars, random ID va progress ko‘rsatish uchun ishlatiladi.
class Helpers {
  // ----------------------------
  // 🔹 SnackBar ko‘rsatish
  // ----------------------------
  static void showSnackBar(BuildContext context, String message,
      {Color bgColor = Colors.black, Color textColor = Colors.white}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: TextStyle(color: textColor),
        ),
        backgroundColor: bgColor,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // ----------------------------
  // 🔹 Loading dialog
  // ----------------------------
  static void showLoadingDialog(BuildContext context, {String text = 'Loading...'}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(color: Colors.white),
            const SizedBox(height: 16),
            Text(
              text,
              style: const TextStyle(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  static void hideDialog(BuildContext context) {
    Navigator.of(context, rootNavigator: true).pop();
  }

  // ----------------------------
  // 🔹 Random ID generator
  // ----------------------------
  static String generateRandomId() {
    // Masalan AI generation fayllari uchun unique ID yaratadi
    return DateTime.now().millisecondsSinceEpoch.toString();
  }

  // ----------------------------
  // 🔹 Simple progress calculation
  // ----------------------------
  static double calculateProgress(int current, int total) {
    if (total == 0) return 0;
    return (current / total).clamp(0.0, 1.0);
  }
}