import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import '../services/local_notification_service.dart';
import '../services/push_service.dart';

class NotificationView extends StatefulWidget {
  final double limit;
  final String title;

  const NotificationView({super.key, required this.limit, required this.title});

  @override
  State<NotificationView> createState() => _NotificationViewState();
}

class _NotificationViewState extends State<NotificationView> {
  double price = 0.0;
  String? fcmToken;

  @override
  void initState() {
    super.initState();
    _setupNotifications();
  }

  void _setupNotifications() async {
    LocalNotificationService.initialize();

    fcmToken = await FirebaseMessaging.instance.getToken();
    print("Device FCM Token: $fcmToken");

    FirebaseMessaging.onMessage.listen((message) {
      LocalNotificationService.showNotification(
        title: message.notification?.title ?? "Alert",
        body: message.notification?.body ?? "",
      );
    });
  }

  void _increasePrice() {
    setState(() {
      price += 20;
    });

    if (price > widget.limit) {
      LocalNotificationService.showNotification(
        title: widget.title,
        body: "Price exceeded \$${widget.limit}. Current: \$${price.toStringAsFixed(2)}",
      );

      if (fcmToken != null) {
        PushService.sendNotification(
          fcmToken!,
          widget.title,
          "Price exceeded \$${widget.limit}. Current: \$${price.toStringAsFixed(2)}",
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Current Price: \$${price.toStringAsFixed(2)}", style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _increasePrice, child: const Text("Increase Price")),
            const SizedBox(height: 10),
            Text("Alert Limit: \$${widget.limit}"),
            const SizedBox(height: 20),
            Text("Device FCM Token: $fcmToken", textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
