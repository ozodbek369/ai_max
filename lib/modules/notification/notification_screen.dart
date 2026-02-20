import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// ----------------------------------------
///  NOTIFICATION MODEL
/// ----------------------------------------
class NotificationModel {
  final String id;
  final String message;
  final DateTime dateTime;
  final String type; // purchase, failed, subscription, warning, update...

  NotificationModel({
    required this.id,
    required this.message,
    required this.dateTime,
    required this.type,
  });
}

/// ----------------------------------------
///  NOTIFICATION CONTROLLER
/// ----------------------------------------
class NotificationController extends GetxController {
  RxList<NotificationModel> notifications = <NotificationModel>[].obs;

  /// Auto delete old notifications (older than 30 days)
  void cleanOldNotifications() {
    final now = DateTime.now();
    notifications.removeWhere(
      (n) => now.difference(n.dateTime).inDays > 30,
    );
  }

  /// Add a new notification
  void addNotification(String message, String type) {
    notifications.insert(
      0, // newest top
      NotificationModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        message: message,
        dateTime: DateTime.now(),
        type: type,
      ),
    );

    cleanOldNotifications();
  }

  /// Group notifications by Today / Yesterday / Date
  Map<String, List<NotificationModel>> groupedByDay() {
    Map<String, List<NotificationModel>> groups = {};

    for (var n in notifications) {
      String key;
      final now = DateTime.now();
      final diff = now.difference(n.dateTime).inDays;

      if (diff == 0) key = "Today";
      else if (diff == 1) key = "Yesterday";
      else key = "${n.dateTime.day} ${_monthName(n.dateTime.month)}";

      groups.putIfAbsent(key, () => []);
      groups[key]!.add(n);
    }

    return groups;
  }

  String _monthName(int m) {
    const names = [
      "",
      "Jan", "Feb", "Mar", "Apr", "May", "Jun",
      "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
    ];
    return names[m];
  }

  // ----------------------------------------
  // READY MADE FUNCTIONS (REAL APP)
  // ----------------------------------------

  void sendPurchaseSuccess(String itemName) =>
      addNotification("You successfully purchased $itemName.", "purchase_success");

  void sendTransactionFailed() =>
      addNotification("Transaction failed due to insufficient balance or technical issue.", "purchase_failed");

  void sendSubscriptionExpired() =>
      addNotification("Your subscription has expired. Please renew to continue using premium features.", "subscription_expired");

  void sendVersionUpdate() =>
      addNotification("A new app version is available. Update now for better performance.", "version_update");

  void sendWarning18plus() =>
      addNotification("We detected inappropriate content. Please follow community rules.", "warning");
}

/// ----------------------------------------
///              NOTIFICATION SCREEN
/// ----------------------------------------
class NotificationScreen extends StatelessWidget {
  final controller = Get.put(NotificationController());

  NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final sw = size.width;
    final sh = size.height;

    double scaleW(double w) => w * sw / 402;
    double scaleH(double h) => h * sh / 874;

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D12),
      body: SafeArea(
        child: Column(
          children: [
            _header(scaleW, scaleH),
            _topNeonLine(size, scaleH),

            Expanded(
              child: Obx(() {
                if (controller.notifications.isEmpty) {
                  return Center(
                    child: Text(
                      "You have no notifications",
                      style: TextStyle(
                        fontFamily: "Alexandria",
                        fontSize: scaleW(16),
                        color: Colors.white60,
                      ),
                    ),
                  );
                }

                final grouped = controller.groupedByDay();

                return ListView(
                  padding: EdgeInsets.symmetric(horizontal: scaleW(15)),
                  children: grouped.entries.map((entry) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: scaleH(15)),

                        Text(
                          entry.key,
                          style: TextStyle(
                            fontFamily: "Alexandria",
                            fontSize: scaleW(16),
                            color: Colors.white70,
                          ),
                        ),

                        SizedBox(height: scaleH(10)),

                        ...entry.value.map((n) => _notificationItem(n, scaleW, scaleH)),
                      ],
                    );
                  }).toList(),
                );
              }),
            ),

            Padding(
              padding: EdgeInsets.only(bottom: scaleH(20)),
              child: Text(
                "That’s all your notifications from last 30 days",
                style: TextStyle(
                  fontFamily: "Alexandria",
                  fontSize: scaleW(15),
                  color: Color(0xFF515978),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ---------------- Header ----------------
  Widget _header(double Function(double) scaleW, double Function(double) scaleH) {
    return Stack(
      children: [
        Center(
          child: Padding(
            padding: EdgeInsets.only(top: scaleH(10)),
            child: Text(
              "Notification",
              style: TextStyle(
                fontFamily: "Alexandria",
                fontWeight: FontWeight.w500,
                fontSize: scaleW(20),
                foreground: Paint()
                  ..shader = LinearGradient(
                    colors: [Colors.white, Color(0xFF999999)],
                  ).createShader(Rect.fromLTWH(0, 0, 200, scaleH(20))),
              ),
            ),
          ),
        ),

        Positioned(
          left: scaleW(10),
          top: scaleH(10),
          child: GestureDetector(
            onTap: () => Get.back(),
            child: Image.asset(
              "assets/icons/back.png",
              width: scaleW(24),
              height: scaleH(24),
            ),
          ),
        ),
      ],
    );
  }

  /// ---------------- Top Neon Line ----------------
  Widget _topNeonLine(Size size, double Function(double) scaleH) {
    return Container(
      margin: EdgeInsets.only(top: scaleH(10), bottom: scaleH(10)),
      height: scaleH(3),
      width: size.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(scaleH(50)),
        gradient: const LinearGradient(
          colors: [
            Color(0xFFFF2CF7),
            Color(0xFFFB047B),
            Color(0xFFFF7EBC),
            Colors.white,
            Color(0xFF49FFE9),
            Color(0xFF130EFF),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.pinkAccent,
            blurRadius: 12,
            offset: Offset(3, -3),
          ),
          BoxShadow(
            color: Colors.blueAccent,
            blurRadius: 12,
            offset: Offset(-3, 3),
          ),
        ],
      ),
    );
  }

  /// ---------------- One Notification Item ----------------
  Widget _notificationItem(NotificationModel n, double Function(double) scaleW, double Function(double) scaleH) {
    return Container(
      margin: EdgeInsets.only(bottom: scaleH(20)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: scaleW(40),
            height: scaleH(40),
            decoration: BoxDecoration(
              color: Colors.white12,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.bolt,
              color: Colors.white,
              size: scaleW(22),
            ),
          ),

          SizedBox(width: scaleW(10)),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  n.message,
                  style: TextStyle(
                    fontFamily: "Alexandria",
                    fontSize: scaleW(15),
                    height: 1.4,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: scaleH(4)),
                Text(
                  _formatTime(n.dateTime),
                  style: TextStyle(
                    fontFamily: "Alexandria",
                    fontSize: scaleW(13),
                    color: Colors.white54,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime dt) =>
      "${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}";
}
