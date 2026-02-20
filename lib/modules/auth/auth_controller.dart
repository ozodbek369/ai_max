import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class AuthController extends GetxController {
  final storage = GetStorage();

  var isLoading = false.obs;
  String apiBase = "https://your-backend.com/api/auth";

  // ========================
  //   SAVE TOKENS
  // ========================
  void saveTokens(String access, String refresh) {
    storage.write("access_token", access);
    storage.write("refresh_token", refresh);
  }

  // ========================
  //   GET TOKENS
  // ========================
  String? get accessToken => storage.read("access_token");
  String? get refreshToken => storage.read("refresh_token");

  // ========================
  //   LOG OUT
  // ========================
  void logout() {
    storage.erase();
    Get.offAllNamed("/auth");
  }

  // ========================
  //  LOGIN WITH GOOGLE
  // ========================
  Future<void> loginWithGoogle() async {
    try {
      isLoading.value = true;

      final googleUser = await GoogleSignIn().signIn();

      if (googleUser == null) throw "Google login cancelled";

      final auth = await googleUser.authentication;

      // Send token to backend for verification
      final res = await http.post(
        Uri.parse("$apiBase/google"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"id_token": auth.idToken}),
      );

      if (res.statusCode != 200) throw jsonDecode(res.body)["message"];

      final data = jsonDecode(res.body);

      // Save backend tokens
      saveTokens(data["access_token"], data["refresh_token"]);

      Get.offAllNamed("/home");

    } catch (e) {
      Get.snackbar("Login Failed", e.toString(),
          backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }

  // ========================
  //  LOGIN WITH APPLE
  // ========================
  Future<void> loginWithApple() async {
    try {
      isLoading.value = true;

      final appleRes = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      // Send Apple token to backend
      final res = await http.post(
        Uri.parse("$apiBase/apple"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"identity_token": appleRes.identityToken}),
      );

      if (res.statusCode != 200) throw jsonDecode(res.body)["message"];

      final data = jsonDecode(res.body);

      saveTokens(data["access_token"], data["refresh_token"]);

      Get.offAllNamed("/home");

    } catch (e) {
      Get.snackbar("Apple Login Failed", e.toString(),
          backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }

  // ========================
  //   REFRESH TOKEN
  // ========================
  Future<void> refreshTokenIfNeeded() async {
    if (refreshToken == null) return;

    try {
      final res = await http.post(
        Uri.parse("$apiBase/refresh"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"refresh_token": refreshToken}),
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        saveTokens(data["access_token"], data["refresh_token"]);
      } else {
        logout();
      }
    } catch (e) {
      logout();
    }
  }
}