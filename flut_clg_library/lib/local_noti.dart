//
//
//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
// class NotificationPage extends StatefulWidget {
//   const NotificationPage({Key? key}) : super(key: key);
//
//   @override
//   State<NotificationPage> createState() => _NotificationPageState();
// }
//
// class _NotificationPageState extends State<NotificationPage> {
//   final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
//   FlutterLocalNotificationsPlugin();
//
//   bool notificationsAllowed = false;
//
//   @override
//   void initState() {
//     super.initState();
//     Future.delayed(Duration.zero, () async {
//       await initializeNotifications();
//     });
//   }
//
//   /// Initialize local notifications and request permission
//   Future<void> initializeNotifications() async {
//     const AndroidInitializationSettings androidInit =
//     AndroidInitializationSettings('@mipmap/ic_launcher');
//
//     const DarwinInitializationSettings iosInit = DarwinInitializationSettings(
//       requestAlertPermission: true,
//       requestBadgePermission: true,
//       requestSoundPermission: true,
//     );
//
//     const InitializationSettings initSettings =
//     InitializationSettings(android: androidInit, iOS: iosInit);
//
//     await flutterLocalNotificationsPlugin.initialize(initSettings);
//
//     // Request permissions
//     await flutterLocalNotificationsPlugin
//         .resolvePlatformSpecificImplementation<
//         AndroidFlutterLocalNotificationsPlugin>()
//         ?.requestNotificationsPermission();
//
//     await flutterLocalNotificationsPlugin
//         .resolvePlatformSpecificImplementation<
//         IOSFlutterLocalNotificationsPlugin>()
//         ?.requestPermissions(alert: true, badge: true, sound: true);
//
//     // Check if permissions are enabled
//     notificationsAllowed = await flutterLocalNotificationsPlugin
//         .resolvePlatformSpecificImplementation<
//         AndroidFlutterLocalNotificationsPlugin>()
//         ?.areNotificationsEnabled() ??
//         false;
//
//     print("🔔 Notification permission granted: $notificationsAllowed");
//   }
//
//   /// Show local notification instantly
//   Future<void> showLocalNotification(String title, String message) async {
//     if (!notificationsAllowed) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text("Notifications are disabled. Enable them in settings."),
//         ),
//       );
//       return;
//     }
//
//     const AndroidNotificationDetails androidDetails =
//     AndroidNotificationDetails(
//       'simple_channel',
//       'Simple Notifications',
//       channelDescription: 'Instant notifications from backend',
//       importance: Importance.max,
//       priority: Priority.high,
//       icon: '@mipmap/ic_launcher',
//       color: Color(0xFF667EEA),
//     );
//
//     const NotificationDetails notifDetails =
//     NotificationDetails(android: androidDetails);
//
//     await flutterLocalNotificationsPlugin.show(
//       DateTime.now().millisecondsSinceEpoch ~/ 1000, // unique ID
//       title,
//       message,
//       notifDetails,
//     );
//
//     print("✅ Notification shown: $title - $message");
//   }
//
//   /// Fetch issues and trigger notifications for unpaid fines
//   Future<void> viewUsers() async {
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url') ?? '';
//       String lid = sh.getString('lid') ?? '';
//
//       String apiUrl = '$urls/ctsd_viewissues/';
//       print("📡 Calling API: $apiUrl");
//
//       var response = await http.post(Uri.parse(apiUrl), body: {'lid': lid});
//       print("📩 Response: ${response.body}");
//
//       var jsonData = json.decode(response.body);
//
//       if (jsonData['status'] == 'ok') {
//         List dataList = jsonData['data'] ?? [];
//         bool foundFine = false;
//
//         for (var item in dataList) {
//           final book = item['book']?.toString() ?? 'Unknown Book';
//           final fineStr = item['fine']?.toString() ?? '0';
//           final fineStatus =
//               item['finestatus']?.toString().toLowerCase() ?? 'unknown';
//           final statusStr = (item['status']?.toString() ?? '').toLowerCase();
//
//           final fineValue = double.tryParse(fineStr) ?? 0;
//
//           print(
//               "📘 Book: $book | Fine: $fineValue | FineStatus: $fineStatus | Status: $statusStr");
//
//           // Show notification if fine > 0 regardless of status
//           if (fineValue > 0) {
//             foundFine = true;
//             await showLocalNotification(
//               "Library Fine Alert",
//               "Book: $book | Fine: ₹$fineValue | Status: ${fineStatus[0].toUpperCase()}${fineStatus.substring(1)}",
//             );
//           }
//         }
//
//         if (!foundFine) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text("No fines found in your account.")),
//           );
//         }
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("Backend returned error status.")),
//         );
//       }
//     } catch (e) {
//       print("❌ Error fetching Issues: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Error: $e")),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Library Notifications'),
//         backgroundColor: Colors.indigo,
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Text(
//               'Press the button to fetch backend fines\nand show local notifications.',
//               textAlign: TextAlign.center,
//               style: TextStyle(fontSize: 16),
//             ),
//             const SizedBox(height: 25),
//
//             // 🔘 BUTTON TO TRIGGER BACKEND + NOTIFICATION
//             ElevatedButton.icon(
//               onPressed: () async {
//                 await viewUsers();
//               },
//               icon: const Icon(Icons.notifications_active),
//               label: const Text("Check & Show Fines"),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.indigo,
//                 padding:
//                 const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//               ),
//             ),
//
//             const SizedBox(height: 20),
//
//             // 🧪 TEST LOCAL NOTIFICATION
//             ElevatedButton.icon(
//               onPressed: () {
//                 showLocalNotification(
//                   "Test Notification",
//                   "This is a local test message.",
//                 );
//               },
//               icon: const Icon(Icons.info_outline),
//               label: const Text("Show Test Notification"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
//



import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({Key? key}) : super(key: key);

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  bool notificationsAllowed = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () async {
      await initializeNotifications();
      await viewUsers(); // 👈 Automatically trigger on page open
    });
  }

  /// Initialize local notifications and request permission
  Future<void> initializeNotifications() async {
    const AndroidInitializationSettings androidInit =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings iosInit = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings initSettings =
    InitializationSettings(android: androidInit, iOS: iosInit);

    await flutterLocalNotificationsPlugin.initialize(initSettings);

    // Request permissions
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(alert: true, badge: true, sound: true);

    // Check if permissions are enabled
    notificationsAllowed = await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.areNotificationsEnabled() ??
        false;

    print("🔔 Notification permission granted: $notificationsAllowed");
  }

  /// Show local notification instantly
  Future<void> showLocalNotification(String title, String message) async {
    if (!notificationsAllowed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Notifications are disabled. Enable them in settings."),
        ),
      );
      return;
    }

    const AndroidNotificationDetails androidDetails =
    AndroidNotificationDetails(
      'simple_channel',
      'Simple Notifications',
      channelDescription: 'Instant notifications from backend',
      importance: Importance.max,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
      color: Color(0xFF667EEA),
    );

    const NotificationDetails notifDetails =
    NotificationDetails(android: androidDetails);

    await flutterLocalNotificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000, // unique ID
      title,
      message,
      notifDetails,
    );

    print("✅ Notification shown: $title - $message");
  }

  /// Fetch issues and trigger notifications for unpaid fines
  Future<void> viewUsers() async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url') ?? '';
      String lid = sh.getString('lid') ?? '';

      String apiUrl = '$urls/ctsd_viewissues/';
      print("📡 Calling API: $apiUrl");

      var response = await http.post(Uri.parse(apiUrl), body: {'lid': lid});
      print("📩 Response: ${response.body}");

      var jsonData = json.decode(response.body);

      if (jsonData['status'] == 'ok') {
        List dataList = jsonData['data'] ?? [];
        bool foundFine = false;

        for (var item in dataList) {
          final book = item['book']?.toString() ?? 'Unknown Book';
          final fineStr = item['fine']?.toString() ?? '0';
          final fineStatus =
              item['finestatus']?.toString().toLowerCase() ?? 'unknown';
          final statusStr = (item['status']?.toString() ?? '').toLowerCase();

          final fineValue = double.tryParse(fineStr) ?? 0;

          print(
              "📘 Book: $book | Fine: $fineValue | FineStatus: $fineStatus | Status: $statusStr");

          // 🔔 Show notification only when fine > 0 and status == 'unpaid'
          if (fineValue > 0 && fineStatus == 'unpaid') {
            foundFine = true;
            await showLocalNotification(
              "Library Fine Alert",
              "Book: $book | Fine: ₹$fineValue | Status: Unpaid",
            );
          }
        }

        if (!foundFine) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("No unpaid fines found.")),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Backend returned error status.")),
        );
      }
    } catch (e) {
      print("❌ Error fetching Issues: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Library Notifications'),
        backgroundColor: Colors.indigo,
      ),
      body: const Center(
        child: Text(
          'Fetching your fines...\nNotifications will appear automatically.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
