//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// import 'home.dart';
//
//
//
// void main() {
//   runApp(const cstd_viewissues_fine());
// }
//
// class cstd_viewissues_fine extends StatelessWidget {
//   const cstd_viewissues_fine({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: cstd_viewissues_finePage(title: 'View Complaint'),
//     );
//   }
// }
//
// class cstd_viewissues_finePage extends StatefulWidget {
//   const cstd_viewissues_finePage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<cstd_viewissues_finePage> createState() => cstd_viewissues_finePageState();
// }
//
// class cstd_viewissues_finePageState extends State<cstd_viewissues_finePage> {
//   List<Map<String, dynamic>> users = [];
//
//   @override
//   void initState() {
//     super.initState();
//     viewUsers();
//   }
//
//   Future<void> viewUsers() async {
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url') ?? '';
//       String lid = sh.getString('lid') ?? '';
//
//       String apiUrl = '$urls/ctsd_viewissues/';
//       var response = await http.post(Uri.parse(apiUrl), body: {
//         'lid':lid
//       });
//       var jsonData = json.decode(response.body);
//
//       if (jsonData['status'] == 'ok') {
//         List<Map<String, dynamic>> tempList = [];
//         for (var item in jsonData['data']) {
//           tempList.add({
//             'id': item['id'].toString(),
//             'book': item['book'].toString(),
//             'issuedate': item['issuedate'].toString(),
//             'returndate': item['returndate'].toString(),
//             'fine': item['fine'].toString(),
//             'status': item['status'].toString(),
//
//
//           });
//         }
//         setState(() {
//           users = tempList;
//         });
//       }
//     } catch (e) {
//       print("Error fetching Issues: $e");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const Cstd_homePage()),
//         );
//         return false;
//       },
//       child: Scaffold(
//
//         body: users.isEmpty
//             ? const Center(child: CircularProgressIndicator())
//             : ListView.builder(
//           shrinkWrap: true,
//           physics: const BouncingScrollPhysics(),
//           itemCount: users.length,
//           itemBuilder: (context, index) {
//             final user = users[index];
//             return Card(
//               margin: const EdgeInsets.all(10),
//               elevation: 5,
//               child: ListTile(
//                 title: Text("Book: ${
//                     user['book']}",
//                   style: const TextStyle(fontWeight: FontWeight.bold),
//                 ),
//                 subtitle: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text("Issue date : ${user['issuedate']}"),
//                     Text("Actual returndate : ${user['returndate']}"),
//                     Text("Fine : ${user['fine']}"),
//                     Text("Status : ${user['status']}"),
//
//
//
//                   ],
//
//
//                 ),
//
//
//               ),
//
//             );
//           },
//         ),
//       ),
//     );
//   }
// }


// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// import 'home.dart';
//
// void main() {
//   runApp(const cstd_viewissues_fine());
// }
//
// class cstd_viewissues_fine extends StatelessWidget {
//   const cstd_viewissues_fine({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: const Color(0xFF26A69A),
//           brightness: Brightness.light,
//         ),
//         useMaterial3: true,
//       ),
//       home: const cstd_viewissues_finePage(title: 'Library Issues & Fines'),
//     );
//   }
// }
//
// class cstd_viewissues_finePage extends StatefulWidget {
//   const cstd_viewissues_finePage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<cstd_viewissues_finePage> createState() => cstd_viewissues_finePageState();
// }
//
// class cstd_viewissues_finePageState extends State<cstd_viewissues_finePage> {
//   List<Map<String, dynamic>> users = [];
//
//   @override
//   void initState() {
//     super.initState();
//     viewUsers();
//   }
//
//   Future<void> viewUsers() async {
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url') ?? '';
//       String lid = sh.getString('lid') ?? '';
//
//       String apiUrl = '$urls/ctsd_viewissues/';
//       var response = await http.post(Uri.parse(apiUrl), body: {
//         'lid': lid
//       });
//       var jsonData = json.decode(response.body);
//
//       if (jsonData['status'] == 'ok') {
//         List<Map<String, dynamic>> tempList = [];
//         for (var item in jsonData['data']) {
//           tempList.add({
//             'id': item['id'].toString(),
//             'book': item['book'].toString(),
//             'issuedate': item['issuedate'].toString(),
//             'returndate': item['returndate'].toString(),
//             'fine': item['fine'].toString(),
//             'status': item['status'].toString(),
//             'finestatus': item['finestatus'].toString(),
//           });
//         }
//         setState(() {
//           users = tempList;
//         });
//       }
//     } catch (e) {
//       print("Error fetching Issues: $e");
//     }
//   }
//
//   Color _getStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case 'paid':
//         return Colors.green;
//       case 'pending':
//         return Colors.orange;
//       case 'overdue':
//         return Colors.red;
//       default:
//         return Colors.grey;
//     }
//   }
//
//   IconData _getStatusIcon(String status) {
//     switch (status.toLowerCase()) {
//       case 'paid':
//         return Icons.check_circle;
//       case 'pending':
//         return Icons.pending;
//       case 'overdue':
//         return Icons.warning;
//       default:
//         return Icons.help;
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const Cstd_homePage()),
//         );
//         return false;
//       },
//       child: Scaffold(
//         backgroundColor: const Color(0xFFF7FDFC),
//         body: users.isEmpty
//             ? Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const CircularProgressIndicator(
//                 valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF26A69A)),
//               ),
//               const SizedBox(height: 16),
//               Text(
//                 'Loading issues...',
//                 style: TextStyle(
//                   fontSize: 16,
//                   color: Colors.grey[600],
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//             ],
//           ),
//         )
//             : RefreshIndicator(
//           onRefresh: viewUsers,
//           child: CustomScrollView(
//             physics: const BouncingScrollPhysics(),
//             slivers: [
//               SliverList(
//                 delegate: SliverChildBuilderDelegate(
//                       (context, index) {
//                     final user = users[index];
//                     final isFine = user['fine'] != null &&
//                         user['fine'].isNotEmpty &&
//                         user['fine'] != '0';
//
//                     return Container(
//                       margin: const EdgeInsets.fromLTRB(20, 12, 20, 12),
//                       child: Material(
//                         borderRadius: BorderRadius.circular(20),
//                         elevation: 2,
//                         color: Colors.white,
//                         child: Padding(
//                           padding: const EdgeInsets.all(20),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Expanded(
//                                     child: Text(
//                                       user['book'],
//                                       style: const TextStyle(
//                                         fontSize: 18,
//                                         fontWeight: FontWeight.w700,
//                                         color: Colors.black87,
//                                       ),
//                                       maxLines: 2,
//                                       overflow: TextOverflow.ellipsis,
//                                     ),
//                                   ),
//                                   const SizedBox(width: 12),
//                                   Container(
//                                     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                                     decoration: BoxDecoration(
//                                       color: _getStatusColor(user['status']).withOpacity(0.1),
//                                       borderRadius: BorderRadius.circular(20),
//                                       border: Border.all(
//                                         color: _getStatusColor(user['status']).withOpacity(0.3),
//                                         width: 1,
//                                       ),
//                                     ),
//                                     child: Row(
//                                       mainAxisSize: MainAxisSize.min,
//                                       children: [
//                                         Icon(
//                                           _getStatusIcon(user['status']),
//                                           size: 14,
//                                           color: _getStatusColor(user['status']),
//                                         ),
//                                         const SizedBox(width: 6),
//                                         Text(
//                                           user['status'],
//                                           style: TextStyle(
//                                             fontSize: 12,
//                                             fontWeight: FontWeight.w600,
//                                             color: _getStatusColor(user['status']),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               const SizedBox(height: 16),
//                               _buildDetailRow(
//                                 Icons.calendar_today_rounded,
//                                 'Issued on',
//                                 user['issuedate'],
//                               ),
//                               const SizedBox(height: 12),
//                               _buildDetailRow(
//                                 Icons.calendar_month_rounded,
//                                 'Return date',
//                                 user['returndate'],
//                               ),
//                               const SizedBox(height: 16),
//
//                               // Fine Section (always show fine status)
//                               Container(
//                                 padding: const EdgeInsets.all(16),
//                                 decoration: BoxDecoration(
//                                   color: user['fine'] != '0'
//                                       ? const Color(0xFFFFEBEE)
//                                       : const Color(0xFFE8F5E8),
//                                   borderRadius: BorderRadius.circular(16),
//                                   border: Border.all(
//                                     color: user['fine'] != '0'
//                                         ? Colors.red.withOpacity(0.2)
//                                         : Colors.green.withOpacity(0.2),
//                                     width: 1,
//                                   ),
//                                 ),
//                                 child: Row(
//                                   children: [
//                                     Container(
//                                       padding: const EdgeInsets.all(8),
//                                       decoration: BoxDecoration(
//                                         color: user['fine'] != '0'
//                                             ? Colors.red.withOpacity(0.1)
//                                             : Colors.green.withOpacity(0.1),
//                                         shape: BoxShape.circle,
//                                       ),
//                                       child: Icon(
//                                         user['fine'] != '0'
//                                             ? Icons.currency_rupee
//                                             : Icons.check_circle_rounded,
//                                         size: 20,
//                                         color: user['fine'] != '0' ? Colors.red : Colors.green,
//                                       ),
//                                     ),
//                                     const SizedBox(width: 12),
//                                     Expanded(
//                                       child: Column(
//                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                         children: [
//                                           Text(
//                                             user['fine'] != '0' ? 'Fine Amount' : 'Fine Status',
//                                             style: TextStyle(
//                                               fontSize: 12,
//                                               color: user['fine'] != '0'
//                                                   ? Colors.red[600]
//                                                   : Colors.green[600],
//                                               fontWeight: FontWeight.w600,
//                                             ),
//                                           ),
//                                           const SizedBox(height: 2),
//                                           user['fine'] != '0'
//                                               ? Column(
//                                             crossAxisAlignment: CrossAxisAlignment.start,
//                                             children: [
//                                               Text(
//                                                 '₹${user['fine']}',
//                                                 style: const TextStyle(
//                                                   fontSize: 18,
//                                                   fontWeight: FontWeight.w700,
//                                                   color: Colors.red,
//                                                 ),
//                                               ),
//                                               const SizedBox(height: 4),
//                                               Text(
//                                                 'Status: ${user['finestatus']}',
//                                                 style: const TextStyle(
//                                                   fontSize: 14,
//                                                   fontWeight: FontWeight.w600,
//                                                   color: Colors.black87,
//                                                 ),
//                                               ),
//                                             ],
//                                           )
//                                               : const Text(
//                                             'No Fine',
//                                             style: TextStyle(
//                                               fontSize: 16,
//                                               fontWeight: FontWeight.w600,
//                                               color: Colors.green,
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                   childCount: users.length,
//                 ),
//               ),
//               const SliverToBoxAdapter(
//                 child: SizedBox(height: 20),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildDetailRow(IconData icon, String label, String value) {
//     return Row(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(8),
//           decoration: BoxDecoration(
//             color: const Color(0xFFE0F2F1),
//             shape: BoxShape.circle,
//           ),
//           child: Icon(
//             icon,
//             size: 18,
//             color: const Color(0xFF26A69A),
//           ),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 label,
//                 style: const TextStyle(
//                   fontSize: 12,
//                   color: Color(0xFF26A69A),
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               const SizedBox(height: 2),
//               Text(
//                 value,
//                 style: const TextStyle(
//                   fontSize: 15,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black87,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }







//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:razorpay_flutter/razorpay_flutter.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// import 'home.dart';
//
// void main() {
//   runApp(const cstd_viewissues_fine());
// }
//
// class cstd_viewissues_fine extends StatelessWidget {
//   const cstd_viewissues_fine({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: const Color(0xFF26A69A),
//           brightness: Brightness.light,
//         ),
//         useMaterial3: true,
//       ),
//       home: const cstd_viewissues_finePage(title: 'Library Issues & Fines'),
//     );
//   }
// }
//
// class cstd_viewissues_finePage extends StatefulWidget {
//   const cstd_viewissues_finePage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<cstd_viewissues_finePage> createState() => cstd_viewissues_finePageState();
// }
//
// class cstd_viewissues_finePageState extends State<cstd_viewissues_finePage> {
//   late Razorpay _razorpay;
//   List<Map<String, dynamic>> users = [];
//   String _lastFineId = '';
//
//   @override
//   void initState() {
//     super.initState();
//
//     // Initialize Razorpay
//     _razorpay = Razorpay();
//     _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
//     _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
//     _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
//
//     viewUsers();
//   }
//
//   @override
//   void dispose() {
//     _razorpay.clear();
//     super.dispose();
//   }
//
//   void _handlePaymentSuccess(PaymentSuccessResponse response) {
//     print("Payment Successful: ${response.paymentId}");
//
//     if (_lastFineId.isNotEmpty) {
//       markFinePaid(_lastFineId);
//       _lastFineId = '';
//     }
//   }
//
//   void _handlePaymentError(PaymentFailureResponse response) {
//     print("Payment Error: ${response.code} - ${response.message}");
//   }
//
//   void _handleExternalWallet(ExternalWalletResponse response) {
//     print("External Wallet: ${response.walletName}");
//   }
//
//   void _openCheckout(int amount, String issueId) {
//     var options = {
//       'key': 'rzp_test_HKCAwYtLt0rwQe',
//       'amount': amount * 100, // amount in paise
//       'name': 'Library Fine Payment',
//       'description': 'Issue ID: $issueId',
//       'prefill': {'contact': '9747360170', 'email': 'tlikhil@gmail.com'},
//       'external': {'wallets': ['paytm']},
//     };
//
//     try {
//       _razorpay.open(options);
//     } catch (e) {
//       debugPrint('Error: ${e.toString()}');
//     }
//   }
//
//   void _onPayFinePressed(String fineId, int amount) {
//     _lastFineId = fineId;
//     _openCheckout(amount, fineId);
//   }
//
//   Future<void> markFinePaid(String fineId) async {
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url') ?? '';
//       String lid = sh.getString('lid') ?? '';
//
//       String apiUrl = '$urls/cstd_payfine/'; // backend endpoint
//       var response = await http.post(Uri.parse(apiUrl), body: {
//         'fine_id': fineId,
//         'lid': lid,
//       });
//
//       var jsonData = json.decode(response.body);
//       if (jsonData['status'] == 'ok') {
//         viewUsers();
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Fine paid successfully!')),
//         );
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Failed to update fine status')),
//         );
//       }
//     } catch (e) {
//       print("Error updating fine status: $e");
//     }
//   }
//
//   Future<void> viewUsers() async {
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url') ?? '';
//       String lid = sh.getString('lid') ?? '';
//
//       String apiUrl = '$urls/ctsd_viewissues/';
//       var response = await http.post(Uri.parse(apiUrl), body: {'lid': lid});
//       var jsonData = json.decode(response.body);
//
//       if (jsonData['status'] == 'ok') {
//         List<Map<String, dynamic>> tempList = [];
//         for (var item in jsonData['data']) {
//           tempList.add({
//             'id': item['id'].toString(),
//             'book': item['book'].toString(),
//             'issuedate': item['issuedate'].toString(),
//             'returndate': item['returndate'].toString(),
//             'fine': item['fine'].toString(),
//             'status': item['status'].toString(),
//             'finestatus': item['finestatus'].toString(),
//           });
//         }
//         setState(() {
//           users = tempList;
//         });
//       }
//     } catch (e) {
//       print("Error fetching Issues: $e");
//     }
//   }
//
//   Color _getStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case 'paid':
//         return Colors.green;
//       case 'pending':
//         return Colors.orange;
//       case 'overdue':
//         return Colors.red;
//       default:
//         return Colors.grey;
//     }
//   }
//
//   IconData _getStatusIcon(String status) {
//     switch (status.toLowerCase()) {
//       case 'paid':
//         return Icons.check_circle;
//       case 'pending':
//         return Icons.pending;
//       case 'overdue':
//         return Icons.warning;
//       default:
//         return Icons.help;
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const Cstd_homePage()),
//         );
//         return false;
//       },
//       child: Scaffold(
//         backgroundColor: const Color(0xFFF7FDFC),
//         body: users.isEmpty
//             ? Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const CircularProgressIndicator(
//                 valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF26A69A)),
//               ),
//               const SizedBox(height: 16),
//               Text(
//                 'Loading issues...',
//                 style: TextStyle(
//                   fontSize: 16,
//                   color: Colors.grey[600],
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//             ],
//           ),
//         )
//             : RefreshIndicator(
//           onRefresh: viewUsers,
//           child: CustomScrollView(
//             physics: const BouncingScrollPhysics(),
//             slivers: [
//               SliverList(
//                 delegate: SliverChildBuilderDelegate(
//                       (context, index) {
//                     final user = users[index];
//                     final isFine = user['fine'] != null &&
//                         user['fine'].isNotEmpty &&
//                         user['fine'] != '0';
//
//                     return Container(
//                       margin: const EdgeInsets.fromLTRB(20, 12, 20, 12),
//                       child: Material(
//                         borderRadius: BorderRadius.circular(20),
//                         elevation: 2,
//                         color: Colors.white,
//                         child: Padding(
//                           padding: const EdgeInsets.all(20),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Expanded(
//                                     child: Text(
//                                       user['book'],
//                                       style: const TextStyle(
//                                         fontSize: 18,
//                                         fontWeight: FontWeight.w700,
//                                         color: Colors.black87,
//                                       ),
//                                       maxLines: 2,
//                                       overflow: TextOverflow.ellipsis,
//                                     ),
//                                   ),
//                                   const SizedBox(width: 12),
//                                   Container(
//                                     padding: const EdgeInsets.symmetric(
//                                         horizontal: 12, vertical: 6),
//                                     decoration: BoxDecoration(
//                                       color: _getStatusColor(user['status'])
//                                           .withOpacity(0.1),
//                                       borderRadius: BorderRadius.circular(20),
//                                       border: Border.all(
//                                         color: _getStatusColor(user['status'])
//                                             .withOpacity(0.3),
//                                         width: 1,
//                                       ),
//                                     ),
//                                     child: Row(
//                                       mainAxisSize: MainAxisSize.min,
//                                       children: [
//                                         Icon(
//                                           _getStatusIcon(user['status']),
//                                           size: 14,
//                                           color: _getStatusColor(user['status']),
//                                         ),
//                                         const SizedBox(width: 6),
//                                         Text(
//                                           user['status'],
//                                           style: TextStyle(
//                                             fontSize: 12,
//                                             fontWeight: FontWeight.w600,
//                                             color: _getStatusColor(user['status']),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               const SizedBox(height: 16),
//                               _buildDetailRow(
//                                 Icons.calendar_today_rounded,
//                                 'Issued on',
//                                 user['issuedate'],
//                               ),
//                               const SizedBox(height: 12),
//                               _buildDetailRow(
//                                 Icons.calendar_month_rounded,
//                                 'Return date',
//                                 user['returndate'],
//                               ),
//                               const SizedBox(height: 16),
//                               // Fine Section
//                               Container(
//                                 padding: const EdgeInsets.all(16),
//                                 decoration: BoxDecoration(
//                                   color: user['fine'] != '0'
//                                       ? const Color(0xFFFFEBEE)
//                                       : const Color(0xFFE8F5E8),
//                                   borderRadius: BorderRadius.circular(16),
//                                   border: Border.all(
//                                     color: user['fine'] != '0'
//                                         ? Colors.red.withOpacity(0.2)
//                                         : Colors.green.withOpacity(0.2),
//                                     width: 1,
//                                   ),
//                                 ),
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Row(
//                                       children: [
//                                         Container(
//                                           padding: const EdgeInsets.all(8),
//                                           decoration: BoxDecoration(
//                                             color: user['fine'] != '0'
//                                                 ? Colors.red.withOpacity(0.1)
//                                                 : Colors.green.withOpacity(0.1),
//                                             shape: BoxShape.circle,
//                                           ),
//                                           child: Icon(
//                                             user['fine'] != '0'
//                                                 ? Icons.currency_rupee
//                                                 : Icons.check_circle_rounded,
//                                             size: 20,
//                                             color:
//                                             user['fine'] != '0' ? Colors.red : Colors.green,
//                                           ),
//                                         ),
//                                         const SizedBox(width: 12),
//                                         Expanded(
//                                           child: Column(
//                                             crossAxisAlignment: CrossAxisAlignment.start,
//                                             children: [
//                                               Text(
//                                                 user['fine'] != '0'
//                                                     ? 'Fine Amount'
//                                                     : 'Fine Status',
//                                                 style: TextStyle(
//                                                   fontSize: 12,
//                                                   color: user['fine'] != '0'
//                                                       ? Colors.red[600]
//                                                       : Colors.green[600],
//                                                   fontWeight: FontWeight.w600,
//                                                 ),
//                                               ),
//                                               const SizedBox(height: 2),
//                                               user['fine'] != '0'
//                                                   ? Column(
//                                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                                 children: [
//                                                   Text(
//                                                     '₹${user['fine']}',
//                                                     style: const TextStyle(
//                                                       fontSize: 18,
//                                                       fontWeight: FontWeight.w700,
//                                                       color: Colors.red,
//                                                     ),
//                                                   ),
//                                                   const SizedBox(height: 4),
//                                                   Text(
//                                                     'Status: ${user['finestatus']}',
//                                                     style: const TextStyle(
//                                                       fontSize: 14,
//                                                       fontWeight: FontWeight.w600,
//                                                       color: Colors.black87,
//                                                     ),
//                                                   ),
//                                                   const SizedBox(height: 8),
//                                                   ElevatedButton(
//                                                     onPressed: () {
//                                                       int fineAmount = int.tryParse(user['fine']) ?? 0;
//                                                       _onPayFinePressed(user['id'], fineAmount);
//                                                     },
//                                                     child: const Text('Pay Fine'),
//                                                   ),
//                                                 ],
//                                               )
//                                                   : const Text(
//                                                 'No Fine',
//                                                 style: TextStyle(
//                                                   fontSize: 16,
//                                                   fontWeight: FontWeight.w600,
//                                                   color: Colors.green,
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                   childCount: users.length,
//                 ),
//               ),
//               const SliverToBoxAdapter(
//                 child: SizedBox(height: 20),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildDetailRow(IconData icon, String label, String value) {
//     return Row(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(8),
//           decoration: const BoxDecoration(
//             color: Color(0xFFE0F2F1),
//             shape: BoxShape.circle,
//           ),
//           child: Icon(
//             icon,
//             size: 18,
//             color: const Color(0xFF26A69A),
//           ),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 label,
//                 style: const TextStyle(
//                   fontSize: 12,
//                   color: Color(0xFF26A69A),
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               const SizedBox(height: 2),
//               Text(
//                 value,
//                 style: const TextStyle(
//                   fontSize: 15,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black87,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }




import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import 'home.dart';

void main() {
  runApp(const cstd_viewissues_fine());
}

class cstd_viewissues_fine extends StatelessWidget {
  const cstd_viewissues_fine({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF26A69A),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const cstd_viewissues_finePage(title: 'Library Issues & Fines'),
    );
  }
}

class cstd_viewissues_finePage extends StatefulWidget {
  const cstd_viewissues_finePage({super.key, required this.title});
  final String title;

  @override
  State<cstd_viewissues_finePage> createState() => cstd_viewissues_finePageState();
}

class cstd_viewissues_finePageState extends State<cstd_viewissues_finePage> {
  late Razorpay _razorpay;
  List<Map<String, dynamic>> users = [];
  String _lastFineId = '';

  @override
  void initState() {
    super.initState();

    // Initialize Razorpay
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);

    viewUsers();
  }

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    print("Payment Successful: ${response.paymentId}");

    if (_lastFineId.isNotEmpty) {
      markFinePaid(_lastFineId);
      _lastFineId = '';
    }
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    print("Payment Error: ${response.code} - ${response.message}");
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    print("External Wallet: ${response.walletName}");
  }

  void _openCheckout(int amount, String issueId) {
    var options = {
      'key': 'rzp_test_HKCAwYtLt0rwQe',
      'amount': amount * 100, // amount in paise
      'name': 'Library Fine Payment',
      'description': 'Issue ID: $issueId',
      'prefill': {'contact': '9747360170', 'email': 'tlikhil@gmail.com'},
      'external': {'wallets': ['paytm']},
    };

    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint('Error: ${e.toString()}');
    }
  }

  void _onPayFinePressed(String fineId, int amount) {
    _lastFineId = fineId;
    _openCheckout(amount, fineId);
  }

  Future<void> markFinePaid(String fineId) async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url') ?? '';
      String lid = sh.getString('lid') ?? '';

      String apiUrl = '$urls/cstd_payfine/'; // backend endpoint
      var response = await http.post(Uri.parse(apiUrl), body: {
        'fine_id': fineId,
        'lid': lid,
      });

      var jsonData = json.decode(response.body);
      if (jsonData['status'] == 'ok') {
        viewUsers();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Fine paid successfully!')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to update fine status')),
        );
      }
    } catch (e) {
      print("Error updating fine status: $e");
    }
  }

  Future<void> viewUsers() async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url') ?? '';
      String lid = sh.getString('lid') ?? '';

      String apiUrl = '$urls/ctsd_viewissues/';
      var response = await http.post(Uri.parse(apiUrl), body: {'lid': lid});
      var jsonData = json.decode(response.body);

      if (jsonData['status'] == 'ok') {
        List<Map<String, dynamic>> tempList = [];
        for (var item in jsonData['data']) {
          tempList.add({
            'id': item['id'].toString(),
            'book': item['book'].toString(),
            'issuedate': item['issuedate'].toString(),
            'returndate': item['returndate'].toString(),
            'fine': item['fine'].toString(),
            'status': item['status'].toString(),
            'finestatus': item['finestatus'].toString(),
          });
        }
        setState(() {
          users = tempList;
        });
      }
    } catch (e) {
      print("Error fetching Issues: $e");
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'paid':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'overdue':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'paid':
        return Icons.check_circle;
      case 'pending':
        return Icons.pending;
      case 'overdue':
        return Icons.warning;
      default:
        return Icons.help;
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Cstd_homePage()),
        );
        return false;
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF7FDFC),
        body: users.isEmpty
            ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF26A69A)),
              ),
              const SizedBox(height: 16),
              Text(
                'Loading issues...',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        )
            : RefreshIndicator(
          onRefresh: viewUsers,
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    final user = users[index];
                    final isFine = user['fine'] != null &&
                        user['fine'].isNotEmpty &&
                        user['fine'] != '0';

                    return Container(
                      margin: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                      child: Material(
                        borderRadius: BorderRadius.circular(20),
                        elevation: 2,
                        color: Colors.white,
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text(
                                      user['book'],
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.black87,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: _getStatusColor(user['status'])
                                          .withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                        color: _getStatusColor(user['status'])
                                            .withOpacity(0.3),
                                        width: 1,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          _getStatusIcon(user['status']),
                                          size: 14,
                                          color: _getStatusColor(user['status']),
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          user['status'],
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: _getStatusColor(user['status']),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              _buildDetailRow(
                                Icons.calendar_today_rounded,
                                'Issued on',
                                user['issuedate'],
                              ),
                              const SizedBox(height: 12),
                              _buildDetailRow(
                                Icons.calendar_month_rounded,
                                'Return date',
                                user['returndate'],
                              ),
                              const SizedBox(height: 16),
                              // Fine Section
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: user['fine'] != '0'
                                      ? const Color(0xFFFFEBEE)
                                      : const Color(0xFFE8F5E8),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: user['fine'] != '0'
                                        ? Colors.red.withOpacity(0.2)
                                        : Colors.green.withOpacity(0.2),
                                    width: 1,
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            color: user['fine'] != '0'
                                                ? Colors.red.withOpacity(0.1)
                                                : Colors.green.withOpacity(0.1),
                                            shape: BoxShape.circle,
                                          ),
                                          child: Icon(
                                            user['fine'] != '0'
                                                ? Icons.currency_rupee
                                                : Icons.check_circle_rounded,
                                            size: 20,
                                            color:
                                            user['fine'] != '0' ? Colors.red : Colors.green,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                user['fine'] != '0'
                                                    ? 'Fine Amount'
                                                    : 'Fine Status',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  color: user['fine'] != '0'
                                                      ? Colors.red[600]
                                                      : Colors.green[600],
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              const SizedBox(height: 2),
                                              user['fine'] != '0'
                                                  ? Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    '₹${user['fine']}',
                                                    style: const TextStyle(
                                                      fontSize: 18,
                                                      fontWeight: FontWeight.w700,
                                                      color: Colors.red,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 4),
                                                  Text(
                                                    'Status: ${user['finestatus']}',
                                                    style: const TextStyle(
                                                      fontSize: 14,
                                                      fontWeight: FontWeight.w600,
                                                      color: Colors.black87,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 8),
                                                  // Only show Pay button if status is not 'paid'
                                                  if (user['finestatus'].toLowerCase() != 'paid')
                                                    ElevatedButton(
                                                      onPressed: () {
                                                        int fineAmount = int.tryParse(user['fine']) ?? 0;
                                                        _onPayFinePressed(user['id'], fineAmount);
                                                      },
                                                      child: const Text('Pay Fine'),
                                                    ),
                                                ],
                                              )
                                                  : const Text(
                                                'No Fine',
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.green,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                  childCount: users.length,
                ),
              ),
              const SliverToBoxAdapter(
                child: SizedBox(height: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: const BoxDecoration(
            color: Color(0xFFE0F2F1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: 18,
            color: const Color(0xFF26A69A),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF26A69A),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
