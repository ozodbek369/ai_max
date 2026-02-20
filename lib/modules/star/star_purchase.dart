// star_purchase.dart
import 'dart:async';
import 'dart:convert';
import 'package:ai_max/modules/home/user_star_balance.dart'; // User balance bilan integratsiya
import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:http/http.dart' as http;

import 'star_controller.dart';

class StarPurchase {
  static final InAppPurchase _iap = InAppPurchase.instance;
  static late StreamSubscription<List<PurchaseDetails>> _subscription;

  static List<ProductDetails> _products = [];

  /// UI uchun listener, masalan home screenda balansni update qilish
  static void Function(int addedStars)? purchaseListener;

  /// ================= INIT =================
  static Future<void> init() async {
    final bool available = await _iap.isAvailable();
    if (!available) {
      debugPrint("Billing not available");
      return;
    }

    // Purchase streamga ulanadi
    _subscription = _iap.purchaseStream.listen(
      _listenToPurchaseUpdated,
      onDone: () => _subscription.cancel(),
      onError: (error) => debugPrint("Purchase Stream Error: $error"),
    );

    // Mahsulotlarni yuklash
    await _loadProducts();
  }

  /// ================= LOAD PRODUCTS =================
  static Future<void> _loadProducts() async {
    final StarController controller = StarController();

    final Set<String> ids = {
      ...controller.subscriptions.map((e) => e['id'] as String),
      ...controller.starPackages.map((e) => e['id'] as String),
    };

    final response = await _iap.queryProductDetails(ids);

    if (response.error != null) {
      debugPrint("Product Query Error: ${response.error}");
      return;
    }

    _products = response.productDetails;
  }

  /// ================= PURCHASE =================
  static Future<void> purchase(String productId) async {
    final product = _products.firstWhere((p) => p.id == productId);

    final PurchaseParam purchaseParam = PurchaseParam(productDetails: product);

    await _iap.buyConsumable(
      purchaseParam: purchaseParam,
      autoConsume: false, // ❗ Backend verify qilgandan keyin consume qilamiz
    );
  }

  /// ================= LISTENER =================
  static void _listenToPurchaseUpdated(
      List<PurchaseDetails> purchaseDetailsList) async {
    for (final purchaseDetails in purchaseDetailsList) {
      if (purchaseDetails.status == PurchaseStatus.purchased) {
        await _verifyWithBackend(purchaseDetails);
      }

      if (purchaseDetails.pendingCompletePurchase) {
        await _iap.completePurchase(purchaseDetails);
      }
    }
  }

  /// ================= BACKEND VERIFY =================
  static Future<void> _verifyWithBackend(
      PurchaseDetails purchaseDetails) async {
    try {
      final response = await http.post(
        Uri.parse("https://YOUR_BACKEND_URL/api/verify_purchase"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "productId": purchaseDetails.productID,
          "purchaseToken": purchaseDetails.verificationData.serverVerificationData,
          "userId": "USER_ID_HERE", // O'zingizning user ID bilan almashtiring
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data["success"] == true) {
  debugPrint("Purchase verified by server");

  // Serverdan kelgan star miqdori
  final int addedStars = data["stars"] as int;

  // User balance yangilash
  await UserStarBalance().addStars(addedStars);

  // UI listener chaqirish (masalan home screen)
  if (purchaseListener != null) {
    purchaseListener!(addedStars);
  }

  // Consumable purchase complete qilinadi
  await _iap.completePurchase(purchaseDetails);
}
      } else {
        debugPrint("Backend verification failed: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("Backend verify error: $e");
    }
  }

  /// ================= DISPOSE =================
  static void dispose() {
    _subscription.cancel();
  }
}