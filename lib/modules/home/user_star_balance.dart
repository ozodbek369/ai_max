// user_star_balance.dart
import 'dart:async';
import 'package:ai_max/modules/star/star_purchase.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserStarBalance extends ChangeNotifier {
  static final UserStarBalance _instance = UserStarBalance._internal();

  factory UserStarBalance() {
    return _instance;
  }

  UserStarBalance._internal();

  int _stars = 0;
  int get stars => _stars;

  /// ================= VALUE NOTIFIER =================
  /// Home screen va boshqa UI lar uchun real-time update
  final ValueNotifier<int> starNotifier = ValueNotifier<int>(0);

  /// ================= INIT =================
  /// App ochilganda chaqiriladi
  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _stars = prefs.getInt('user_stars') ?? 0;

    // ValueNotifier ga dastlabki qiymatni qo‘shish
    starNotifier.value = _stars;
    notifyListeners();

    // StarPurchase listener orqali purchase bo‘lsa balansni yangilaymiz
    StarPurchase.purchaseListener = (int addedStars) {
      addStars(addedStars);
    };
  }

  /// ================= ADD STARS =================
  /// Server verify qilgandan keyin star qo‘shish
  Future<void> addStars(int value) async {
    _stars += value;

    // SharedPreferences ga saqlash
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('user_stars', _stars);

    // UI uchun notifier update
    starNotifier.value = _stars;
    notifyListeners();
  }

  /// ================= REMOVE STARS =================
  Future<void> removeStars(int value) async {
    if (_stars >= value) {
      _stars -= value;

      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('user_stars', _stars);

      // UI uchun notifier update
      starNotifier.value = _stars;
      notifyListeners();
    }
  }
}