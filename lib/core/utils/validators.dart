/// Validators – foydalanuvchi kiritgan malumotlarni tekshirish.
/// Real AI ilovada: Sign Up / Sign In / Star purchase / Generation forms uchun ishlatiladi.
class Validators {
  // ----------------------------
  // 🔹 Email formatini tekshiradi
  // ----------------------------
  static bool isValidEmail(String email) {
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return regex.hasMatch(email);
  }

  // ----------------------------
  // 🔹 Password tekshirish (minimum 6 belgi)
  // ----------------------------
  static bool isValidPassword(String password) {
    return password.length >= 6;
  }

  // ----------------------------
  // 🔹 Username tekshirish (minimum 3 belgi)
  // ----------------------------
  static bool isValidUsername(String username) {
    return username.trim().length >= 3;
  }

  // ----------------------------
  // 🔹 Star yoki credit tekshirish (musbat son bo‘lishi)
  // ----------------------------
  static bool isValidStarCount(int star) {
    return star > 0;
  }

  // ----------------------------
  // 🔹 Text input tekshirish (bo‘sh bo‘lmasligi)
  // ----------------------------
  static bool isNotEmpty(String value) {
    return value.trim().isNotEmpty;
  }

  // ----------------------------
  // 🔹 URL tekshirish (image/video links)
  // ----------------------------
  static bool isValidUrl(String url) {
    final regex = RegExp(
        r'^(http|https):\/\/([\w.]+\/?)\S*');
    return regex.hasMatch(url);
  }
}