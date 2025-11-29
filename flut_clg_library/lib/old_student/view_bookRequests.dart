// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:fluttertoast/fluttertoast.dart';
//
// import 'chat.dart';
// import 'home.dart';
//
// void main() {
//   runApp(const oldstd_verifyrequests());
// }
//
// class oldstd_verifyrequests extends StatelessWidget {
//   const oldstd_verifyrequests({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: oldstd_verifyrequestsPage(title: 'View Requests'),
//     );
//   }
// }
//
// class oldstd_verifyrequestsPage extends StatefulWidget {
//   const oldstd_verifyrequestsPage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<oldstd_verifyrequestsPage> createState() => oldstd_verifyrequestsPageState();
// }
//
// class oldstd_verifyrequestsPageState extends State<oldstd_verifyrequestsPage> {
//   List<Map<String, dynamic>> users = [];
//   bool isLoading = true;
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
//       if (urls.isEmpty || lid.isEmpty) {
//         Fluttertoast.showToast(msg: 'Configuration error');
//         return;
//       }
//
//       String apiUrl = '$urls/oldstd_verifyrequests/';
//       var response = await http.post(Uri.parse(apiUrl), body: {
//         'lid': lid
//       });
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//
//         if (jsonData['status'] == 'ok') {
//           List<Map<String, dynamic>> tempList = [];
//           for (var item in jsonData['data']) {
//             tempList.add({
//               'id': item['id']?.toString() ?? 'N/A',
//               'nid': item['nid']?.toString() ?? 'N/A',
//               'book': item['book']?.toString() ?? 'N/A',
//               'student': item['student']?.toString() ?? 'N/A',
//               'date': item['date']?.toString() ?? 'N/A',
//               'status': item['status']?.toString() ?? 'N/A',
//             });
//           }
//           setState(() {
//             users = tempList;
//             isLoading = false;
//           });
//         } else {
//           setState(() {
//             isLoading = false;
//           });
//           Fluttertoast.showToast(msg: 'No requests found');
//         }
//       } else {
//         setState(() {
//           isLoading = false;
//         });
//         Fluttertoast.showToast(msg: 'Server error: ${response.statusCode}');
//       }
//     } catch (e) {
//       setState(() {
//         isLoading = false;
//       });
//       print("Error fetching : $e");
//       Fluttertoast.showToast(msg: 'Network error: $e');
//     }
//   }
//
//   Future<void> _updateServiceStatus(String serviceId, String endpoint, String action) async {
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url') ?? '';
//
//       if (urls.isEmpty) {
//         Fluttertoast.showToast(msg: 'Configuration error');
//         return;
//       }
//
//       var request = http.MultipartRequest('POST', Uri.parse('$urls/$endpoint/'));
//       request.fields['id'] = serviceId;
//
//       var response = await request.send();
//       var res = await http.Response.fromStream(response);
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(res.body);
//
//         if (jsonData['status'] == 'ok') {
//           Fluttertoast.showToast(msg: jsonData['message'] ?? '$action successful');
//           // Refresh the list instead of navigating away
//           await viewUsers();
//         } else {
//           Fluttertoast.showToast(msg: jsonData['message'] ?? '$action failed. Try again.');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Server error: ${response.statusCode}');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: 'Error: $e');
//       print('$action error: $e');
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const oldstd_homePage()),
//         );
//         return false;
//       },
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text(widget.title),
//           centerTitle: true,
//         ),
//         body: isLoading
//             ? const Center(child: CircularProgressIndicator())
//             : users.isEmpty
//             ? const Center(
//           child: Text(
//             'No Requests found',
//             style: TextStyle(fontSize: 18),
//           ),
//         )
//             : ListView.builder(
//           shrinkWrap: true,
//           physics: const BouncingScrollPhysics(),
//           itemCount: users.length,
//           itemBuilder: (context, index) {
//             final user = users[index];
//             return Card(
//               margin: const EdgeInsets.all(10),
//               elevation: 5,
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "Book: ${user['book']}",
//                       style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     Text("student: ${user['student']}"),
//                     Text("Date: ${user['date']}"),
//                     Text("Status: ${user['status']}"),
//
//                     const SizedBox(height: 16),
//
//                     if (user['status']?.toLowerCase() != 'approved')
//                       SizedBox(
//                         width: double.infinity,
//                         child: ElevatedButton(
//                           onPressed: () => _updateServiceStatus(
//                               user['id'],
//                               'oldstd_approve_rqst',
//                               'Approve'
//                           ),
//                           style: ElevatedButton.styleFrom(
//                             padding: const EdgeInsets.symmetric(vertical: 15),
//                             backgroundColor: Colors.green,
//                           ),
//                           child: const Text(
//                             'Approve',
//                             style: TextStyle(color: Colors.white, fontSize: 16),
//                           ),
//                         ),
//                       ),
//
//                     if (user['status']?.toLowerCase() != 'rejected')
//                       const SizedBox(height: 8),
//
//                     if (user['status']?.toLowerCase() != 'rejected')
//                       SizedBox(
//                         width: double.infinity,
//                         child: ElevatedButton(
//                           onPressed: () => _updateServiceStatus(
//                               user['id'],
//                               'oldstd_reject_rqst',
//                               'Reject'
//                           ),
//                           style: ElevatedButton.styleFrom(
//                             padding: const EdgeInsets.symmetric(vertical: 15),
//                             backgroundColor: Colors.red,
//                           ),
//                           child: const Text(
//                             'Reject',
//                             style: TextStyle(color: Colors.white, fontSize: 16),
//                           ),
//                         ),
//                       ),
//                     ElevatedButton(
//                       onPressed: () async {
//                         SharedPreferences sh = await SharedPreferences.getInstance();
//                         sh.setString('nid', user['nid'].toString());
//                         print("Saved nidddddddddddddddddddddddddddd: ${user['nid']}");
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) =>
//                                 old_to_new_chatPage(title: ''),
//                           ),
//                         );
//                       },
//                       style: ElevatedButton.styleFrom(
//                         padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
//                         backgroundColor: Colors.blue,
//                       ),
//                       child: const Text(
//                         'Chat ',
//                         style: TextStyle(color: Colors.white, fontSize: 16),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';

import 'chat.dart';
import 'home.dart';

void main() {
  runApp(const oldstd_verifyrequests());
}

class oldstd_verifyrequests extends StatelessWidget {
  const oldstd_verifyrequests({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF26A69A),
        ),
        useMaterial3: true,
      ),
      home: const oldstd_verifyrequestsPage(title: 'Book Requests'),
    );
  }
}

class oldstd_verifyrequestsPage extends StatefulWidget {
  const oldstd_verifyrequestsPage({super.key, required this.title});
  final String title;

  @override
  State<oldstd_verifyrequestsPage> createState() => oldstd_verifyrequestsPageState();
}

class oldstd_verifyrequestsPageState extends State<oldstd_verifyrequestsPage> {
  List<Map<String, dynamic>> users = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    viewUsers();
  }

  Future<void> viewUsers() async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url') ?? '';
      String lid = sh.getString('lid') ?? '';

      if (urls.isEmpty || lid.isEmpty) {
        Fluttertoast.showToast(msg: 'Configuration error');
        return;
      }

      String apiUrl = '$urls/oldstd_verifyrequests/';
      var response = await http.post(Uri.parse(apiUrl), body: {
        'lid': lid
      });

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);

        if (jsonData['status'] == 'ok') {
          List<Map<String, dynamic>> tempList = [];
          for (var item in jsonData['data']) {
            tempList.add({
              'id': item['id']?.toString() ?? 'N/A',
              'nid': item['nid']?.toString() ?? 'N/A',
              'book': item['book']?.toString() ?? 'N/A',
              'student': item['student']?.toString() ?? 'N/A',
              'date': item['date']?.toString() ?? 'N/A',
              'status': item['status']?.toString() ?? 'N/A',
            });
          }
          setState(() {
            users = tempList;
            isLoading = false;
          });
        } else {
          setState(() {
            isLoading = false;
          });
          Fluttertoast.showToast(msg: 'No requests found');
        }
      } else {
        setState(() {
          isLoading = false;
        });
        Fluttertoast.showToast(msg: 'Server error: ${response.statusCode}');
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      print("Error fetching : $e");
      Fluttertoast.showToast(msg: 'Network error: $e');
    }
  }

  Future<void> _updateServiceStatus(String serviceId, String endpoint, String action) async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url') ?? '';

      if (urls.isEmpty) {
        Fluttertoast.showToast(msg: 'Configuration error');
        return;
      }

      var request = http.MultipartRequest('POST', Uri.parse('$urls/$endpoint/'));
      request.fields['id'] = serviceId;

      var response = await request.send();
      var res = await http.Response.fromStream(response);

      if (response.statusCode == 200) {
        var jsonData = json.decode(res.body);

        if (jsonData['status'] == 'ok') {
          Fluttertoast.showToast(msg: jsonData['message'] ?? '$action successful');
          // Refresh the list instead of navigating away
          await viewUsers();
        } else {
          Fluttertoast.showToast(msg: jsonData['message'] ?? '$action failed. Try again.');
        }
      } else {
        Fluttertoast.showToast(msg: 'Server error: ${response.statusCode}');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: 'Error: $e');
      print('$action error: $e');
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return Colors.green;
      case 'rejected':
        return Colors.red;
      case 'pending':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return Icons.check_circle;
      case 'rejected':
        return Icons.cancel;
      case 'pending':
        return Icons.pending;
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
          MaterialPageRoute(builder: (context) => const oldstd_homePage()),
        );
        return false;
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF7FDFC),
        body: CustomScrollView(

          physics: const BouncingScrollPhysics(),

          slivers: [
            // Header
            // SliverToBoxAdapter(
            //   child: Container(
            //     padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
            //     decoration: const BoxDecoration(
            //       gradient: LinearGradient(
            //         begin: Alignment.topLeft,
            //         end: Alignment.bottomRight,
            //         colors: [
            //           Color(0xFF26A69A),
            //           Color(0xFF4DB6AC),
            //         ],
            //       ),
            //       borderRadius: BorderRadius.only(
            //         bottomLeft: Radius.circular(32),
            //         bottomRight: Radius.circular(32),
            //       ),
            //     ),
            //     child: Column(
            //       // children: [
            //       //   Row(
            //       //     children: [
            //       //       IconButton(
            //       //         onPressed: () {
            //       //           Navigator.pushReplacement(
            //       //             context,
            //       //             MaterialPageRoute(builder: (context) => const oldstd_homePage()),
            //       //           );
            //       //         },
            //       //         icon: Container(
            //       //           padding: const EdgeInsets.all(8),
            //       //           decoration: BoxDecoration(
            //       //             color: Colors.white.withOpacity(0.2),
            //       //             shape: BoxShape.circle,
            //       //           ),
            //       //           child: const Icon(
            //       //             Icons.arrow_back_ios_new_rounded,
            //       //             size: 18,
            //       //             color: Colors.white,
            //       //           ),
            //       //         ),
            //       //       ),
            //       //       const SizedBox(width: 8),
            //       //       Expanded(
            //       //         child: Text(
            //       //           widget.title,
            //       //           style: const TextStyle(
            //       //             fontSize: 24,
            //       //             fontWeight: FontWeight.w700,
            //       //             color: Colors.white,
            //       //           ),
            //       //         ),
            //       //       ),
            //       //     ],
            //       //   ),
            //       //   const SizedBox(height: 16),
            //       //   Text(
            //       //     users.isEmpty ? 'No requests yet' : '${users.length} request${users.length == 1 ? '' : 's'} received',
            //       //     style: const TextStyle(
            //       //       fontSize: 16,
            //       //       color: Colors.white70,
            //       //       fontWeight: FontWeight.w500,
            //       //     ),
            //       //   ),
            //       // ],
            //     ),
            //   ),
            // ),
            // Content
            isLoading
                ? SliverFillRemaining(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF26A69A)),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Loading requests...',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            )
                : users.isEmpty
                ? SliverFillRemaining(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.request_page_rounded,
                    size: 80,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No Requests Found',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Book requests will appear here',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            )
                : SliverList(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final user = users[index];
                  final isApproved = user['status']?.toLowerCase() == 'approved';
                  final isRejected = user['status']?.toLowerCase() == 'rejected';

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
                            // Header with Status
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Status Badge
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: _getStatusColor(user['status']).withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: _getStatusColor(user['status']).withOpacity(0.3),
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
                                // Date
                                Text(
                                  user['date'],
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),

                            // Book Details
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE3F2FD),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: const Color(0xFFBBDEFB),
                                  width: 1,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(6),
                                        decoration: const BoxDecoration(
                                          color: Color(0xFF2196F3),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.book_rounded,
                                          size: 16,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      const Text(
                                        'Book Request',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF1976D2),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    user['book'],
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 12),

                            // Student Details
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE8F5E8),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: const Color(0xFFC8E6C9),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: const BoxDecoration(
                                      color: Color(0xFF4CAF50),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.person_rounded,
                                      size: 16,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          'Requested by',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.grey,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          user['student'],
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
                              ),
                            ),
                            const SizedBox(height: 20),

                            // Action Buttons
                            if (!isApproved && !isRejected)
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildActionButton(
                                      icon: Icons.check_rounded,
                                      label: 'Approve',
                                      color: Colors.green,
                                      onTap: () => _updateServiceStatus(
                                          user['id'],
                                          'oldstd_approve_rqst',
                                          'Approve'
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _buildActionButton(
                                      icon: Icons.close_rounded,
                                      label: 'Reject',
                                      color: Colors.red,
                                      onTap: () => _updateServiceStatus(
                                          user['id'],
                                          'oldstd_reject_rqst',
                                          'Reject'
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                            // Chat Button
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton.icon(
                                onPressed: () async {
                                  SharedPreferences sh = await SharedPreferences.getInstance();
                                  sh.setString('nid', user['nid'].toString());
                                  print("Saved nid: ${user['nid']}");
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => old_to_new_chatPage(title: ''),
                                    ),
                                  );
                                },
                                style: OutlinedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  side: const BorderSide(color: Color(0xFF26A69A)),
                                ),
                                icon: const Icon(
                                  Icons.chat_rounded,
                                  size: 18,
                                  color: Color(0xFF26A69A),
                                ),
                                label: const Text(
                                  'Chat with Student',
                                  style: TextStyle(
                                    color: Color(0xFF26A69A),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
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
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 0,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 18,
            color: Colors.white,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}