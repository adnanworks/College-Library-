
//
//
// import 'package:flut_college_library/current_student/send_complaint.dart';
// import 'package:flut_college_library/current_student/view_issues_fines.dart';
// import 'package:flut_college_library/current_student/view_libraryBookings.dart';
// import 'package:flut_college_library/current_student/view_librarybooks.dart';
// import 'package:flut_college_library/current_student/view_olbooksendrequest.dart';
// import 'package:flut_college_library/current_student/view_oldStudents.dart';
// import 'package:flut_college_library/current_student/view_oldbooks.dart';
// import 'package:flut_college_library/current_student/view_profile.dart';
// import 'package:flutter/material.dart';
// import 'package:lottie/lottie.dart';
//
// import '../local_noti.dart';
// import '../login_page.dart';
// import 'add_feedback.dart';
// import 'change_pwd.dart';
//
// void main() {
//   runApp(const Cstd_home());
// }
//
// class Cstd_home extends StatelessWidget {
//   const Cstd_home({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'College Library',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: const Color(0xFF008080), // Teal blue
//           brightness: Brightness.light,
//         ),
//         useMaterial3: true,
//       ),
//       home: const Cstd_homePage(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }
//
// class Cstd_homePage extends StatefulWidget {
//   const Cstd_homePage({super.key});
//
//   @override
//   State<Cstd_homePage> createState() => Cstd_homePageState();
// }
//
// class Cstd_homePageState extends State<Cstd_homePage> {
//   int _currentIndex = 0;
//   int _currentCarouselIndex = 0;
//   final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
//   final PageController _carouselController = PageController();
//
//   // Teal blue color scheme
//   static const Color tealBlue = Color(0xFF008080);
//   static const Color lightTeal = Color(0xFFE0F2F1);
//   static const Color darkTeal = Color(0xFF00695C);
//
//   // Carousel images
//   final List<String> _carouselImages = [
//     'assets/l1.jpg',
//     'assets/l2.jpg',
//     'assets/l3.jpg',
//   ];
//
//   final List<Map<String, dynamic>> _homeFeatures = [
//     {
//       'title': 'Library Books',
//       'lottiePath': 'assets/Books.json',
//       'icon': Icons.library_books_rounded,
//       'page': c_stdViewLibrarybooksPage(title: ''),
//     },
//     {
//       'title': 'Old Books',
//       'lottiePath': 'assets/Books.json',
//       'icon': Icons.menu_book_rounded,
//       'page': cstd_viewoldbooksPage(title: ''),
//     },
//   ];
//
//   final List<Map<String, dynamic>> _bottomNavFeatures = [
//     {
//       'title': 'Libr Bookings',
//       'icon': Icons.bookmark_rounded,
//       'color': tealBlue,
//       'page': cstd_viewLibraryBookingPage(title: '')
//     },
//     {
//       'title': 'Old students',
//       'icon': Icons.school_rounded,
//       'color': tealBlue,
//       'page': cstd_viewoldstudentsPage(title: '')
//     },
//     {
//       'title': 'Issues',
//       'icon': Icons.warning_rounded,
//       'color': tealBlue,
//       'page': cstd_viewissues_finePage(title: '')
//     },
//     {
//       'title': 'Old Book Requests',
//       'icon': Icons.send_rounded,
//       'color': tealBlue,
//       'page': cstd_viewoldbookrequestPage(title: '')
//     },
//     {
//       'title': 'Feedback',
//       'icon': Icons.feedback_rounded,
//       'color': tealBlue,
//       'page': cstd_addFeedbackPage(title: '')
//     },
//     {
//       'title': 'Complaint',
//       'icon': Icons.support_agent_rounded,
//       'color': tealBlue,
//       'page': cstd_sendComplaintPage(title: '')
//     },
//   ];
//
//   void _navigateToPage(Widget page) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => Scaffold(
//           backgroundColor: lightTeal,
//           appBar: AppBar(
//             title: const Text(
//               'College Library',
//               style: TextStyle(
//                 fontWeight: FontWeight.w600,
//                 fontSize: 18,
//               ),
//             ),
//             centerTitle: true,
//             backgroundColor: Colors.white,
//             foregroundColor: Colors.black87,
//             elevation: 0,
//             leading: IconButton(
//                 icon: const Icon(Icons.arrow_back_rounded),
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => const Cstd_homePage(),
//                     ),
//                   );
//                 }),
//           ),
//           body: page,
//           bottomNavigationBar: _buildBottomNavigationBar(),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildLottieAnimation(String path, IconData fallbackIcon) {
//     return SizedBox(
//       width: 90,
//       height: 70,
//       child: Lottie.asset(
//         path,
//         fit: BoxFit.contain,
//         repeat: true,
//         errorBuilder: (context, error, stackTrace) {
//           // Fallback to icon if Lottie fails to load
//           return Container(
//             decoration: BoxDecoration(
//               color: tealBlue.withOpacity(0.1),
//               shape: BoxShape.circle,
//             ),
//             child: Icon(
//               fallbackIcon,
//               color: tealBlue,
//               size: 30,
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildSmallFeatureCard(Map<String, dynamic> feature) {
//     return Card(
//       elevation: 3,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: InkWell(
//         onTap: () => _navigateToPage(feature['page']),
//         borderRadius: BorderRadius.circular(16),
//         child: Container(
//           padding: const EdgeInsets.all(16),
//           height: 140,
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               // Short quote above the animation
//               Text(
//                 feature['quote'] ?? '',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontSize: 11,
//                   fontStyle: FontStyle.italic,
//                   color: Colors.grey[700],
//                 ),
//                 maxLines: 2,
//                 overflow: TextOverflow.ellipsis,
//               ),
//               const SizedBox(height: 8),
//               _buildLottieAnimation(feature['lottiePath'], feature['icon']),
//               const SizedBox(height: 12),
//               Text(
//                 feature['title'],
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black87,
//                 ),
//                 maxLines: 2,
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildBottomNavigationBar() {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             blurRadius: 8,
//             offset: const Offset(0, -2),
//           ),
//         ],
//       ),
//       child: SafeArea(
//         child: SizedBox(
//           height: 70,
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: [
//               for (int i = 0; i < _bottomNavFeatures.length; i++)
//                 _buildBottomNavItem(_bottomNavFeatures[i], i),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildBottomNavItem(Map<String, dynamic> feature, int index) {
//     return Expanded(
//       child: GestureDetector(
//         onTap: () {
//           setState(() {
//             _currentIndex = index;
//           });
//           _navigateToPage(feature['page']);
//         },
//         child: Container(
//           padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(6),
//                 decoration: BoxDecoration(
//                   color: _currentIndex == index
//                       ? feature['color'].withOpacity(0.2)
//                       : Colors.grey.withOpacity(0.1),
//                   shape: BoxShape.circle,
//                 ),
//                 child: Icon(
//                   feature['icon'],
//                   color:
//                       _currentIndex == index ? feature['color'] : Colors.grey,
//                   size: 20,
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 feature['title'],
//                 style: TextStyle(
//                   fontSize: 8,
//                   fontWeight: _currentIndex == index
//                       ? FontWeight.w600
//                       : FontWeight.w500,
//                   color:
//                       _currentIndex == index ? feature['color'] : Colors.grey,
//                 ),
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildDrawer() {
//     return Drawer(
//       backgroundColor: Colors.white,
//       child: ListView(
//         padding: EdgeInsets.zero,
//         children: [
//           DrawerHeader(
//             decoration: BoxDecoration(
//               color: tealBlue,
//               gradient: LinearGradient(
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 colors: [
//                   tealBlue,
//                   tealBlue.withOpacity(0.8),
//                 ],
//               ),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 Container(
//                   width: 60,
//                   height: 60,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: Colors.white.withOpacity(0.2),
//                     border: Border.all(color: Colors.white, width: 2),
//                   ),
//                   child: const Icon(
//                     Icons.person_rounded,
//                     color: Colors.white,
//                     size: 30,
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 const Text(
//                   'Student Portal',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 18,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   'Current Student',
//                   style: TextStyle(
//                     color: Colors.white.withOpacity(0.8),
//                     fontSize: 14,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           ListTile(
//             leading: Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: tealBlue.withOpacity(0.1),
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(
//                 Icons.person_rounded,
//                 color: tealBlue,
//                 size: 20,
//               ),
//             ),
//             title: const Text(
//               'View Profile',
//               style: TextStyle(
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//             onTap: () {
//               Navigator.pop(context);
//               _navigateToPage(C_std_viewProfilePage(title: ''));
//             },
//           ),
//           ListTile(
//             leading: Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: tealBlue.withOpacity(0.1),
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(
//                 Icons.lock_reset_rounded,
//                 color: tealBlue,
//                 size: 20,
//               ),
//             ),
//             title: const Text(
//               'Change Password',
//               style: TextStyle(
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//             onTap: () {
//               Navigator.pop(context);
//               _navigateToPage(cstd_changepwdPage(title: ''));
//             },
//           ),
//           const Divider(height: 20),
//           ListTile(
//             leading: Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: tealBlue.withOpacity(0.1),
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(
//                 Icons.lock_reset_rounded,
//                 color: tealBlue,
//                 size: 20,
//               ),
//             ),
//             title: const Text(
//               'Local notification',
//               style: TextStyle(
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//             onTap: () {
//               Navigator.pop(context);
//               _navigateToPage(NotificationPage());
//             },
//           ),
//           const Divider(height: 20),
//           ListTile(
//             leading: Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: Colors.red.withOpacity(0.1),
//                 shape: BoxShape.circle,
//               ),
//               child: const Icon(
//                 Icons.logout_rounded,
//                 color: Colors.red,
//                 size: 20,
//               ),
//             ),
//             title: const Text(
//               'Log Out',
//               style: TextStyle(
//                 fontWeight: FontWeight.w500,
//                 color: Colors.red,
//               ),
//             ),
//             onTap: () {
//               Navigator.pop(context);
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(builder: (context) => MyLoginPage(title: '')),
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildCarousel() {
//     return Container(
//       height: 180,
//       margin: const EdgeInsets.only(bottom: 24),
//       child: Stack(
//         children: [
//           PageView.builder(
//             controller: _carouselController,
//             itemCount: _carouselImages.length,
//             onPageChanged: (index) {
//               setState(() {
//                 _currentCarouselIndex = index;
//               });
//             },
//             itemBuilder: (context, index) {
//               return Container(
//                 margin: const EdgeInsets.symmetric(horizontal: 8),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(16),
//                   image: DecorationImage(
//                     image: AssetImage(_carouselImages[index]),
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//                 child: Container(
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(16),
//                     gradient: LinearGradient(
//                       begin: Alignment.bottomCenter,
//                       end: Alignment.topCenter,
//                       colors: [
//                         Colors.black.withOpacity(0.6),
//                         Colors.transparent,
//                       ],
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),
//           Positioned(
//             bottom: 16,
//             left: 0,
//             right: 0,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: List.generate(
//                 _carouselImages.length,
//                 (index) => Container(
//                   width: 8,
//                   height: 8,
//                   margin: const EdgeInsets.symmetric(horizontal: 4),
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: _currentCarouselIndex == index
//                         ? Colors.white
//                         : Colors.white.withOpacity(0.5),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       key: _scaffoldKey,
//       backgroundColor: lightTeal,
//       appBar: AppBar(
//         title: const Text(
//           'College Library',
//           style: TextStyle(
//             fontWeight: FontWeight.w600,
//             fontSize: 18,
//           ),
//         ),
//         centerTitle: true,
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black87,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.menu_rounded),
//           onPressed: () => _scaffoldKey.currentState?.openDrawer(),
//         ),
//       ),
//       drawer: _buildDrawer(),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Welcome Section
//             Container(
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                   colors: [
//                     tealBlue.withOpacity(0.1),
//                     tealBlue.withOpacity(0.05),
//                   ],
//                 ),
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               child: Row(
//                 children: [
//                   Container(
//                     width: 50,
//                     height: 50,
//                     decoration: BoxDecoration(
//                       color: tealBlue,
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Icon(
//                       Icons.school_rounded,
//                       color: Colors.white,
//                       size: 24,
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'Hello, Student!',
//                           style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.w700,
//                             color: tealBlue,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           'Welcome to your library dashboard',
//                           style: TextStyle(
//                             fontSize: 13,
//                             color: Colors.grey[600],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 24),
//
//             // Image Carousel
//             _buildCarousel(),
//
//
//             const Text(
//               '🌟 The Power of Reading',
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w700,
//                 color: Colors.black87,
//               ),
//             ),
//             const SizedBox(height: 16),
//             Text(
//               'Books open doors to worlds we’ve never seen and ideas we’ve never imagined. Inside every page lies knowledge, inspiration, and the power to transform the way we think. The library isn’t just a place for books — it’s a gateway to endless possibilities and lifelong learning.',
//               style: TextStyle(
//                 fontSize: 13,
//                 color: Colors.grey[600],
//               ),
//             ),
//             const SizedBox(height: 16),
//
//             // Feature Cards Grid
//             GridView.builder(
//               shrinkWrap: true,
//               physics: const NeverScrollableScrollPhysics(),
//               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2,
//                 crossAxisSpacing: 16,
//                 mainAxisSpacing: 16,
//                 childAspectRatio: 0.9,
//               ),
//               itemCount: _homeFeatures.length,
//               itemBuilder: (context, index) {
//                 return _buildSmallFeatureCard(_homeFeatures[index]);
//               },
//             ),
//             const SizedBox(height: 40),
//           ],
//         ),
//       ),
//       bottomNavigationBar: _buildBottomNavigationBar(),
//     );
//   }
// }








// import 'dart:convert';
// import 'package:flut_college_library/current_student/send_complaint.dart';
// import 'package:flut_college_library/current_student/view_issues_fines.dart';
// import 'package:flut_college_library/current_student/view_libraryBookings.dart';
// import 'package:flut_college_library/current_student/view_librarybooks.dart';
// import 'package:flut_college_library/current_student/view_olbooksendrequest.dart';
// import 'package:flut_college_library/current_student/view_oldStudents.dart';
// import 'package:flut_college_library/current_student/view_oldbooks.dart';
// import 'package:flut_college_library/current_student/view_profile.dart';
// import 'package:flutter/material.dart';
// import 'package:lottie/lottie.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../local_noti.dart';
// import '../login_page.dart';
// import 'add_feedback.dart';
// import 'change_pwd.dart';
//
// void main() {
//   runApp(const Cstd_home());
// }
//
// class Cstd_home extends StatelessWidget {
//   const Cstd_home({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'College Library',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: const Color(0xFF008080),
//           brightness: Brightness.light,
//         ),
//         useMaterial3: true,
//       ),
//       home: const Cstd_homePage(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }
//
// class Cstd_homePage extends StatefulWidget {
//   const Cstd_homePage({super.key});
//
//   @override
//   State<Cstd_homePage> createState() => Cstd_homePageState();
// }
//
// class Cstd_homePageState extends State<Cstd_homePage> {
//   int _currentIndex = 0;
//   int _currentCarouselIndex = 0;
//   final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
//   final PageController _carouselController = PageController();
//
//   // 🔔 Notification setup
//   final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
//   FlutterLocalNotificationsPlugin();
//   bool notificationsAllowed = false;
//
//   @override
//   void initState() {
//     super.initState();
//     Future.delayed(Duration.zero, () async {
//       await initializeNotifications();
//       await viewUsers(); // 👈 auto-check fines and show notification on home open
//     });
//   }
//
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
//     notificationsAllowed = await flutterLocalNotificationsPlugin
//         .resolvePlatformSpecificImplementation<
//         AndroidFlutterLocalNotificationsPlugin>()
//         ?.areNotificationsEnabled() ??
//         false;
//
//     print("🔔 Notification permission granted: $notificationsAllowed");
//   }
//
//   Future<void> showLocalNotification(String title, String message) async {
//     if (!notificationsAllowed) return;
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
//       DateTime.now().millisecondsSinceEpoch ~/ 1000,
//       title,
//       message,
//       notifDetails,
//     );
//
//     print("✅ Notification shown: $title - $message");
//   }
//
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
//
//         for (var item in dataList) {
//           final book = item['book']?.toString() ?? 'Unknown Book';
//           final fineStr = item['fine']?.toString() ?? '0';
//           final fineStatus =
//               item['finestatus']?.toString().toLowerCase() ?? 'unknown';
//           final fineValue = double.tryParse(fineStr) ?? 0;
//
//           if (fineValue > 0 && fineStatus == 'unpaid') {
//             await showLocalNotification(
//               "Library Fine Alert",
//               "Book: $book | Fine: ₹$fineValue | Status: Unpaid",
//             );
//           }
//         }
//       } else {
//         print("⚠️ Backend returned error status");
//       }
//     } catch (e) {
//       print("❌ Error fetching Issues: $e");
//     }
//   }
//
//   // UI + logic (unchanged)
//   static const Color tealBlue = Color(0xFF008080);
//   static const Color lightTeal = Color(0xFFE0F2F1);
//   static const Color darkTeal = Color(0xFF00695C);
//
//   final List<String> _carouselImages = [
//     'assets/l1.jpg',
//     'assets/l2.jpg',
//     'assets/l3.jpg',
//   ];
//
//   final List<Map<String, dynamic>> _homeFeatures = [
//     {
//       'title': 'Library Books',
//       'lottiePath': 'assets/Books.json',
//       'icon': Icons.library_books_rounded,
//       'page': c_stdViewLibrarybooksPage(title: ''),
//     },
//     {
//       'title': 'Old Books',
//       'lottiePath': 'assets/Books.json',
//       'icon': Icons.menu_book_rounded,
//       'page': cstd_viewoldbooksPage(title: ''),
//     },
//   ];
//
//   final List<Map<String, dynamic>> _bottomNavFeatures = [
//     {
//       'title': 'Libr Bookings',
//       'icon': Icons.bookmark_rounded,
//       'color': tealBlue,
//       'page': cstd_viewLibraryBookingPage(title: '')
//     },
//     {
//       'title': 'Old students',
//       'icon': Icons.school_rounded,
//       'color': tealBlue,
//       'page': cstd_viewoldstudentsPage(title: '')
//     },
//     {
//       'title': 'Issues',
//       'icon': Icons.warning_rounded,
//       'color': tealBlue,
//       'page': cstd_viewissues_finePage(title: '')
//     },
//     {
//       'title': 'Old Book Requests',
//       'icon': Icons.send_rounded,
//       'color': tealBlue,
//       'page': cstd_viewoldbookrequestPage(title: '')
//     },
//     {
//       'title': 'Feedback',
//       'icon': Icons.feedback_rounded,
//       'color': tealBlue,
//       'page': cstd_addFeedbackPage(title: '')
//     },
//     {
//       'title': 'Complaint',
//       'icon': Icons.support_agent_rounded,
//       'color': tealBlue,
//       'page': cstd_sendComplaintPage(title: '')
//     },
//   ];
//
//   void _navigateToPage(Widget page) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => Scaffold(
//           backgroundColor: lightTeal,
//           appBar: AppBar(
//             title: const Text(
//               'College Library',
//               style: TextStyle(
//                 fontWeight: FontWeight.w600,
//                 fontSize: 18,
//               ),
//             ),
//             centerTitle: true,
//             backgroundColor: Colors.white,
//             foregroundColor: Colors.black87,
//             elevation: 0,
//             leading: IconButton(
//                 icon: const Icon(Icons.arrow_back_rounded),
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => const Cstd_homePage(),
//                     ),
//                   );
//                 }),
//           ),
//           body: page,
//           bottomNavigationBar: _buildBottomNavigationBar(),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildLottieAnimation(String path, IconData fallbackIcon) {
//     return SizedBox(
//       width: 90,
//       height: 70,
//       child: Lottie.asset(
//         path,
//         fit: BoxFit.contain,
//         repeat: true,
//         errorBuilder: (context, error, stackTrace) {
//           return Container(
//             decoration: BoxDecoration(
//               color: tealBlue.withOpacity(0.1),
//               shape: BoxShape.circle,
//             ),
//             child: Icon(
//               fallbackIcon,
//               color: tealBlue,
//               size: 30,
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildSmallFeatureCard(Map<String, dynamic> feature) {
//     return Card(
//       elevation: 3,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: InkWell(
//         onTap: () => _navigateToPage(feature['page']),
//         borderRadius: BorderRadius.circular(16),
//         child: Container(
//           padding: const EdgeInsets.all(16),
//           height: 140,
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 feature['quote'] ?? '',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontSize: 11,
//                   fontStyle: FontStyle.italic,
//                   color: Colors.grey[700],
//                 ),
//                 maxLines: 2,
//                 overflow: TextOverflow.ellipsis,
//               ),
//               const SizedBox(height: 8),
//               _buildLottieAnimation(feature['lottiePath'], feature['icon']),
//               const SizedBox(height: 12),
//               Text(
//                 feature['title'],
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black87,
//                 ),
//                 maxLines: 2,
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildBottomNavigationBar() {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             blurRadius: 8,
//             offset: const Offset(0, -2),
//           ),
//         ],
//       ),
//       child: SafeArea(
//         child: SizedBox(
//           height: 70,
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: [
//               for (int i = 0; i < _bottomNavFeatures.length; i++)
//                 _buildBottomNavItem(_bottomNavFeatures[i], i),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildBottomNavItem(Map<String, dynamic> feature, int index) {
//     return Expanded(
//       child: GestureDetector(
//         onTap: () {
//           setState(() {
//             _currentIndex = index;
//           });
//           _navigateToPage(feature['page']);
//         },
//         child: Container(
//           padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(6),
//                 decoration: BoxDecoration(
//                   color: _currentIndex == index
//                       ? feature['color'].withOpacity(0.2)
//                       : Colors.grey.withOpacity(0.1),
//                   shape: BoxShape.circle,
//                 ),
//                 child: Icon(
//                   feature['icon'],
//                   color:
//                   _currentIndex == index ? feature['color'] : Colors.grey,
//                   size: 20,
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 feature['title'],
//                 style: TextStyle(
//                   fontSize: 8,
//                   fontWeight: _currentIndex == index
//                       ? FontWeight.w600
//                       : FontWeight.w500,
//                   color:
//                   _currentIndex == index ? feature['color'] : Colors.grey,
//                 ),
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildDrawer() {
//     return Drawer(
//       backgroundColor: Colors.white,
//       child: ListView(
//         padding: EdgeInsets.zero,
//         children: [
//           DrawerHeader(
//             decoration: BoxDecoration(
//               color: tealBlue,
//               gradient: LinearGradient(
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 colors: [tealBlue, tealBlue.withOpacity(0.8)],
//               ),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 Container(
//                   width: 60,
//                   height: 60,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: Colors.white.withOpacity(0.2),
//                     border: Border.all(color: Colors.white, width: 2),
//                   ),
//                   child: const Icon(
//                     Icons.person_rounded,
//                     color: Colors.white,
//                     size: 30,
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 const Text(
//                   'Student Portal',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 18,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   'Current Student',
//                   style: TextStyle(
//                     color: Colors.white.withOpacity(0.8),
//                     fontSize: 14,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           ListTile(
//             leading: Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: tealBlue.withOpacity(0.1),
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(
//                 Icons.person_rounded,
//                 color: tealBlue,
//                 size: 20,
//               ),
//             ),
//             title: const Text(
//               'View Profile',
//               style: TextStyle(fontWeight: FontWeight.w500),
//             ),
//             onTap: () {
//               Navigator.pop(context);
//               _navigateToPage(C_std_viewProfilePage(title: ''));
//             },
//           ),
//           ListTile(
//             leading: Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: tealBlue.withOpacity(0.1),
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(
//                 Icons.lock_reset_rounded,
//                 color: tealBlue,
//                 size: 20,
//               ),
//             ),
//             title: const Text(
//               'Change Password',
//               style: TextStyle(fontWeight: FontWeight.w500),
//             ),
//             onTap: () {
//               Navigator.pop(context);
//               _navigateToPage(cstd_changepwdPage(title: ''));
//             },
//           ),
//           const Divider(height: 20),
//           ListTile(
//             leading: Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: tealBlue.withOpacity(0.1),
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(
//                 Icons.notifications_active_rounded,
//                 color: tealBlue,
//                 size: 20,
//               ),
//             ),
//             title: const Text(
//               'Local notification',
//               style: TextStyle(fontWeight: FontWeight.w500),
//             ),
//             onTap: () {
//               Navigator.pop(context);
//               _navigateToPage(NotificationPage());
//             },
//           ),
//           const Divider(height: 20),
//           ListTile(
//             leading: Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: Colors.red.withOpacity(0.1),
//                 shape: BoxShape.circle,
//               ),
//               child: const Icon(
//                 Icons.logout_rounded,
//                 color: Colors.red,
//                 size: 20,
//               ),
//             ),
//             title: const Text(
//               'Log Out',
//               style: TextStyle(
//                   fontWeight: FontWeight.w500, color: Colors.red),
//             ),
//             onTap: () {
//               Navigator.pop(context);
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(
//                     builder: (context) => MyLoginPage(title: '')),
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildCarousel() {
//     return Container(
//       height: 180,
//       margin: const EdgeInsets.only(bottom: 24),
//       child: Stack(
//         children: [
//           PageView.builder(
//             controller: _carouselController,
//             itemCount: _carouselImages.length,
//             onPageChanged: (index) {
//               setState(() {
//                 _currentCarouselIndex = index;
//               });
//             },
//             itemBuilder: (context, index) {
//               return Container(
//                 margin: const EdgeInsets.symmetric(horizontal: 8),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(16),
//                   image: DecorationImage(
//                     image: AssetImage(_carouselImages[index]),
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//                 child: Container(
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(16),
//                     gradient: LinearGradient(
//                       begin: Alignment.bottomCenter,
//                       end: Alignment.topCenter,
//                       colors: [
//                         Colors.black.withOpacity(0.6),
//                         Colors.transparent,
//                       ],
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),
//           Positioned(
//             bottom: 16,
//             left: 0,
//             right: 0,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: List.generate(
//                 _carouselImages.length,
//                     (index) => Container(
//                   width: 8,
//                   height: 8,
//                   margin: const EdgeInsets.symmetric(horizontal: 4),
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: _currentCarouselIndex == index
//                         ? Colors.white
//                         : Colors.white.withOpacity(0.5),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       key: _scaffoldKey,
//       backgroundColor: lightTeal,
//       appBar: AppBar(
//         title: const Text(
//           'College Library',
//           style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
//         ),
//         centerTitle: true,
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black87,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.menu_rounded),
//           onPressed: () => _scaffoldKey.currentState?.openDrawer(),
//         ),
//       ),
//       drawer: _buildDrawer(),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildCarousel(),
//             const SizedBox(height: 10),
//             GridView.count(
//               crossAxisCount: 2,
//               physics: const NeverScrollableScrollPhysics(),
//               shrinkWrap: true,
//               childAspectRatio: 0.85,
//               children: _homeFeatures
//                   .map((feature) => _buildSmallFeatureCard(feature))
//                   .toList(),
//             ),
//           ],
//         ),
//       ),
//       bottomNavigationBar: _buildBottomNavigationBar(),
//     );
//   }
// }








import 'dart:convert';
import 'package:flut_college_library/current_student/send_complaint.dart';
import 'package:flut_college_library/current_student/view_issues_fines.dart';
import 'package:flut_college_library/current_student/view_libraryBookings.dart';
import 'package:flut_college_library/current_student/view_librarybooks.dart';
import 'package:flut_college_library/current_student/view_olbooksendrequest.dart';
import 'package:flut_college_library/current_student/view_oldStudents.dart';
import 'package:flut_college_library/current_student/view_oldbooks.dart';
import 'package:flut_college_library/current_student/view_profile.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../local_noti.dart';
import '../login_page.dart';
import 'add_feedback.dart';
import 'change_pwd.dart';

void main() {
  runApp(const Cstd_home());
}

class Cstd_home extends StatelessWidget {
  const Cstd_home({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'College Library',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF008080),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const Cstd_homePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Cstd_homePage extends StatefulWidget {
  const Cstd_homePage({super.key});

  @override
  State<Cstd_homePage> createState() => Cstd_homePageState();
}

class Cstd_homePageState extends State<Cstd_homePage> {
  int _currentIndex = 0;
  int _currentCarouselIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final PageController _carouselController = PageController();

  // 🔔 Notification setup
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();
  bool notificationsAllowed = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () async {
      await initializeNotifications();
      await viewUsers(); // 👈 auto-check fines and show notification on home open
    });
  }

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

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(alert: true, badge: true, sound: true);

    notificationsAllowed = await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.areNotificationsEnabled() ??
        false;

    print("🔔 Notification permission granted: $notificationsAllowed");
  }

  Future<void> showLocalNotification(String title, String message) async {
    if (!notificationsAllowed) return;

    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'simple_channel',
      'Simple Notifications',
      channelDescription: 'Instant notifications from backend',
      importance: Importance.max,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
      color: Color(0xFF667EEA),
    );

    const NotificationDetails notifDetails = NotificationDetails(android: androidDetails);

    await flutterLocalNotificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      message,
      notifDetails,
    );

    print("✅ Notification shown: $title - $message");
  }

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

        for (var item in dataList) {
          final book = item['book']?.toString() ?? 'Unknown Book';
          final fineStr = item['fine']?.toString() ?? '0';
          final fineStatus =
              item['finestatus']?.toString().toLowerCase() ?? 'unknown';
          final fineValue = double.tryParse(fineStr) ?? 0;

          if (fineValue > 0 && fineStatus == 'unpaid') {
            await showLocalNotification(
              "Library Fine Alert",
              "Book: $book | Fine: ₹$fineValue | Status: Unpaid",
            );
          }
        }
      } else {
        print("⚠️ Backend returned error status");
      }
    } catch (e) {
      print("❌ Error fetching Issues: $e");
    }
  }

  // UI + logic (unchanged)
  static const Color tealBlue = Color(0xFF008080);
  static const Color lightTeal = Color(0xFFE0F2F1);
  static const Color darkTeal = Color(0xFF00695C);

  final List<String> _carouselImages = [
    'assets/l1.jpg',
    'assets/l2.jpg',
    'assets/l3.jpg',
  ];

  final List<Map<String, dynamic>> _homeFeatures = [
    {
      'title': 'Library Books',
      'lottiePath': 'assets/Books.json',
      'icon': Icons.library_books_rounded,
      'page': c_stdViewLibrarybooksPage(title: ''),
    },
    {
      'title': 'Old Books',
      'lottiePath': 'assets/Books.json',
      'icon': Icons.menu_book_rounded,
      'page': cstd_viewoldbooksPage(title: ''),
    },
  ];

  final List<Map<String, dynamic>> _bottomNavFeatures = [
    {
      'title': 'Libr Bookings',
      'icon': Icons.bookmark_rounded,
      'color': tealBlue,
      'page': cstd_viewLibraryBookingPage(title: '')
    },
    {
      'title': 'Old students',
      'icon': Icons.school_rounded,
      'color': tealBlue,
      'page': cstd_viewoldstudentsPage(title: '')
    },
    {
      'title': 'Issues',
      'icon': Icons.warning_rounded,
      'color': tealBlue,
      'page': cstd_viewissues_finePage(title: '')
    },
    {
      'title': 'Old Book Requests',
      'icon': Icons.send_rounded,
      'color': tealBlue,
      'page': cstd_viewoldbookrequestPage(title: '')
    },
    {
      'title': 'Feedback',
      'icon': Icons.feedback_rounded,
      'color': tealBlue,
      'page': cstd_addFeedbackPage(title: '')
    },
    {
      'title': 'Complaint',
      'icon': Icons.support_agent_rounded,
      'color': tealBlue,
      'page': cstd_sendComplaintPage(title: '')
    },
  ];

  void _navigateToPage(Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          backgroundColor: lightTeal,
          appBar: AppBar(
            title: const Text(
              'College Library',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
            centerTitle: true,
            backgroundColor: Colors.white,
            foregroundColor: Colors.black87,
            elevation: 0,
            leading: IconButton(
                icon: const Icon(Icons.arrow_back_rounded),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Cstd_homePage(),
                    ),
                  );
                }),
          ),
          body: page,
          bottomNavigationBar: _buildBottomNavigationBar(),
        ),
      ),
    );
  }

  Widget _buildLottieAnimation(String path, IconData fallbackIcon) {
    return SizedBox(
      width: 90,
      height: 70,
      child: Lottie.asset(
        path,
        fit: BoxFit.contain,
        repeat: true,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            decoration: BoxDecoration(
              color: tealBlue.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              fallbackIcon,
              color: tealBlue,
              size: 30,
            ),
          );
        },
      ),
    );
  }

  Widget _buildSmallFeatureCard(Map<String, dynamic> feature) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: () => _navigateToPage(feature['page']),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          height: 140,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildLottieAnimation(feature['lottiePath'], feature['icon']),
              const SizedBox(height: 12),
              Text(
                feature['title'],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: SizedBox(
          height: 70,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              for (int i = 0; i < _bottomNavFeatures.length; i++)
                _buildBottomNavItem(_bottomNavFeatures[i], i),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavItem(Map<String, dynamic> feature, int index) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _currentIndex = index;
          });
          _navigateToPage(feature['page']);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: _currentIndex == index
                      ? feature['color'].withOpacity(0.2)
                      : Colors.grey.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  feature['icon'],
                  color:
                  _currentIndex == index ? feature['color'] : Colors.grey,
                  size: 20,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                feature['title'],
                style: TextStyle(
                  fontSize: 8,
                  fontWeight: _currentIndex == index
                      ? FontWeight.w600
                      : FontWeight.w500,
                  color: _currentIndex == index ? feature['color'] : Colors.grey,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: Colors.white,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: tealBlue,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [tealBlue, tealBlue.withOpacity(0.8)],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.2),
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Icon(
                    Icons.person_rounded,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Student Portal',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Current Student',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: tealBlue.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.person_rounded,
                color: tealBlue,
                size: 20,
              ),
            ),
            title: const Text(
              'View Profile',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            onTap: () {
              Navigator.pop(context);
              _navigateToPage(C_std_viewProfilePage(title: ''));
            },
          ),
          ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: tealBlue.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.lock_reset_rounded,
                color: tealBlue,
                size: 20,
              ),
            ),
            title: const Text(
              'Change Password',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            onTap: () {
              Navigator.pop(context);
              _navigateToPage(cstd_changepwdPage(title: ''));
            },
          ),
          const Divider(height: 20),
          // ListTile(
          //   leading: Container(
          //     padding: const EdgeInsets.all(8),
          //     decoration: BoxDecoration(
          //       color: tealBlue.withOpacity(0.1),
          //       shape: BoxShape.circle,
          //     ),
          //     child: Icon(
          //       Icons.notifications_active_rounded,
          //       color: tealBlue,
          //       size: 20,
          //     ),
          //   ),
          //   title: const Text(
          //     'Local notification',
          //     style: TextStyle(fontWeight: FontWeight.w500),
          //   ),
          //   onTap: () {
          //     Navigator.pop(context);
          //     _navigateToPage(NotificationPage());
          //   },
          // ),
          const Divider(height: 20),
          ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.logout_rounded,
                color: Colors.red,
                size: 20,
              ),
            ),
            title: const Text(
              'Log Out',
              style: TextStyle(
                  fontWeight: FontWeight.w500, color: Colors.red),
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (context) => MyLoginPage(title: '')),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCarousel() {
    return Container(
      height: 180,
      margin: const EdgeInsets.only(bottom: 24),
      child: Stack(
        children: [
          PageView.builder(
            controller: _carouselController,
            itemCount: _carouselImages.length,
            onPageChanged: (index) {
              setState(() {
                _currentCarouselIndex = index;
              });
            },
            itemBuilder: (context, index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                    image: AssetImage(_carouselImages[index]),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withOpacity(0.6),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          Positioned(
            bottom: 16,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _carouselImages.length,
                    (index) => Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _currentCarouselIndex == index
                        ? Colors.white
                        : Colors.white.withOpacity(0.5),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: lightTeal,
      appBar: AppBar(
        title: const Text(
          'College Library',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu_rounded),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
      ),
      drawer: _buildDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCarousel(),
            const SizedBox(height: 10),
            GridView.count(
              crossAxisCount: 2,
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              childAspectRatio: 0.85,
              children: _homeFeatures
                  .map((feature) => _buildSmallFeatureCard(feature))
                  .toList(),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.tealAccent.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    '"Explore. Learn. Grow"',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      fontStyle: FontStyle.italic,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Welcome to your college library!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                      color: Colors.black54,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Discover books, resources, and tools to fuel your curiosity and support your learning',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }
}
