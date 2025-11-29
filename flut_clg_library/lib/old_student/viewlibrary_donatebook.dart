// //
// // import 'dart:convert';
// // import 'package:flutter/material.dart';
// // import 'package:fluttertoast/fluttertoast.dart';
// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:http/http.dart' as http;
// //
// // import 'home.dart';
// //
// // void main() {
// //   runApp(const oldstd_viewlibrary());
// // }
// //
// // class oldstd_viewlibrary extends StatelessWidget {
// //   const oldstd_viewlibrary({Key? key}) : super(key: key);
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return const MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       home: oldstd_viewlibraryPage(title: 'View Old Books'),
// //     );
// //   }
// // }
// //
// // class oldstd_viewlibraryPage extends StatefulWidget {
// //   const oldstd_viewlibraryPage({super.key, required this.title});
// //   final String title;
// //
// //   @override
// //   State<oldstd_viewlibraryPage> createState() => oldstd_viewlibraryPageState();
// // }
// //
// // class oldstd_viewlibraryPageState extends State<oldstd_viewlibraryPage> {
// //   List<Map<String, dynamic>> users = [];
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     viewUsers();
// //   }
// //
// //
// //   Future<void> viewUsers() async {
// //     try {
// //       SharedPreferences sh = await SharedPreferences.getInstance();
// //       String urls = sh.getString('url') ?? '';
// //       String lid = sh.getString('lid') ?? '';
// //
// //       String apiUrl = '$urls/oldstd_viewlibrary/';
// //       var response = await http.post(Uri.parse(apiUrl), body: {'lid': lid});
// //       var jsonData = json.decode(response.body);
// //
// //       if (jsonData['status'] == 'ok') {
// //         List<Map<String, dynamic>> tempList = [];
// //         for (var item in jsonData['data']) {
// //           tempList.add({
// //             'id': item['id'].toString(),
// //             'name': item['name'].toString(),
// //             'phone': item['phone'].toString(),
// //             'qualification': item['qualification'].toString(),
// //             'email': item['email'].toString(),
// //           });
// //         }
// //         setState(() {
// //           users = tempList;
// //         });
// //       }
// //     } catch (e) {
// //       print("Error fetching Librarians: $e");
// //     }
// //   }
// //
// //
// //   Future<void> donateoldbook(String bookId,String library_id) async {
// //     try {
// //       SharedPreferences sh = await SharedPreferences.getInstance();
// //       String url = sh.getString('url').toString();
// //       String lid = sh.getString('lid').toString();
// //
// //       final urls = Uri.parse('$url/oldstd_donatebook/');
// //       final response = await http.post(urls, body: {
// //         'lid': lid,
// //         'book_id': bookId,
// //         'library_id': library_id,
// //       });
// //
// //       if (response.statusCode == 200) {
// //         var jsonData = jsonDecode(response.body);
// //         if (jsonData['status'] == 'ok') {
// //           Fluttertoast.showToast(msg: 'Book buying request send');
// //           Navigator.push(
// //             context,
// //             MaterialPageRoute(
// //               builder: (context) => const oldstd_homePage(),
// //             ),
// //           );
// //         } else {
// //           Fluttertoast.showToast(msg: 'Donate failed');
// //         }
// //       } else {
// //         Fluttertoast.showToast(msg: 'Network Error');
// //       }
// //     } catch (e) {
// //       Fluttertoast.showToast(msg: e.toString());
// //     }
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return WillPopScope(
// //       onWillPop: () async {
// //         Navigator.pushReplacement(
// //           context,
// //           MaterialPageRoute(builder: (context) => const oldstd_homePage()),
// //         );
// //         return false;
// //       },
// //       child: Scaffold(
// //         appBar: AppBar(
// //           title: Text(widget.title),
// //           centerTitle: true,
// //         ),
// //         body: users.isEmpty
// //             ? const Center(child: CircularProgressIndicator())
// //             : ListView.builder(
// //           shrinkWrap: true,
// //           physics: const BouncingScrollPhysics(),
// //           itemCount: users.length,
// //           itemBuilder: (context, index) {
// //             final user = users[index];
// //             return Card(
// //               margin: const EdgeInsets.all(10),
// //               elevation: 5,
// //               child: ListTile(
// //                 title: Text(
// //                   "Name: ${user['name']}",
// //                   style: const TextStyle(fontWeight: FontWeight.bold),
// //                 ),
// //                 subtitle: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     Text("Phone: ${user['phone']}"),
// //                     Text("Qualification: ${user['qualification']}"),
// //                     Text("Email: ${user['email']}"),
// //
// //                     const SizedBox(height: 10),
// //                     SizedBox(
// //                       width: double.infinity,
// //                       child: ElevatedButton(
// //                         onPressed: () async {
// //                           donateoldbook(user['id']);
// //                         },
// //                         style: ElevatedButton.styleFrom(
// //                           padding:
// //                           const EdgeInsets.symmetric(vertical: 15),
// //                           backgroundColor: Colors.blue,
// //                         ),
// //                         child: const Text(
// //                           'Donate',
// //                           style: TextStyle(
// //                               color: Colors.white, fontSize: 16),
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             );
// //           },
// //         ),
// //       ),
// //     );
// //   }
// // }
//
//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// import 'home.dart';
//
// void main() {
//   runApp(const oldstd_viewlibrary());
// }
//
// class oldstd_viewlibrary extends StatelessWidget {
//   const oldstd_viewlibrary({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: oldstd_viewlibraryPage(title: 'Select Library', bookId: ''),
//     );
//   }
// }
//
// class oldstd_viewlibraryPage extends StatefulWidget {
//   final String title;
//   final String bookId;
//
//   const oldstd_viewlibraryPage({
//     super.key,
//     required this.title,
//     required this.bookId,
//   });
//
//   @override
//   State<oldstd_viewlibraryPage> createState() => oldstd_viewlibraryPageState();
// }
//
// class oldstd_viewlibraryPageState extends State<oldstd_viewlibraryPage> {
//   List<Map<String, dynamic>> users = [];
//
//   @override
//   void initState() {
//     super.initState();
//     viewUsers();
//   }
//
//
//   Future<void> viewUsers() async {
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url') ?? '';
//       String lid = sh.getString('lid') ?? '';
//
//       String apiUrl = '$urls/oldstd_viewlibrary/';
//       var response = await http.post(Uri.parse(apiUrl), body: {'lid': lid});
//       var jsonData = json.decode(response.body);
//
//       if (jsonData['status'] == 'ok') {
//         List<Map<String, dynamic>> tempList = [];
//         for (var item in jsonData['data']) {
//           tempList.add({
//             'id': item['id'].toString(),
//             'name': item['name'].toString(),
//             'phone': item['phone'].toString(),
//             'qualification': item['qualification'].toString(),
//             'email': item['email'].toString(),
//           });
//         }
//         setState(() {
//           users = tempList;
//         });
//       }
//     } catch (e) {
//       print("Error fetching libraries: $e");
//     }
//   }
//
//
//   Future<void> donateoldbook(String bookId, String libraryId) async {
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String url = sh.getString('url').toString();
//       String lid = sh.getString('lid').toString();
//
//       final urls = Uri.parse('$url/oldstd_donatebook/');
//       final response = await http.post(urls, body: {
//         'lid': lid,
//         'book_id': bookId,
//         'library_id': libraryId,
//       });
//
//       if (response.statusCode == 200) {
//         var jsonData = jsonDecode(response.body);
//         if (jsonData['status'] == 'ok') {
//           Fluttertoast.showToast(msg: 'Book donation request sent');
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(
//               builder: (context) => const oldstd_homePage(),
//             ),
//           );
//         } else {
//           Fluttertoast.showToast(msg: 'Donation failed');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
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
//                 title: Text(
//                   "Name: ${user['name']}",
//                   style: const TextStyle(fontWeight: FontWeight.bold),
//                 ),
//                 subtitle: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text("Phone: ${user['phone']}"),
//                     Text("Qualification: ${user['qualification']}"),
//                     Text("Email: ${user['email']}"),
//                     const SizedBox(height: 10),
//                     SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton(
//                         onPressed: () async {
//
//                           donateoldbook(widget.bookId, user['id']);
//                         },
//                         style: ElevatedButton.styleFrom(
//                           padding:
//                           const EdgeInsets.symmetric(vertical: 15),
//                           backgroundColor: Colors.blue,
//                         ),
//                         child: const Text(
//                           'Donate',
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 16,
//                           ),
//                         ),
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
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import 'home.dart';

void main() {
  runApp(const oldstd_viewlibrary());
}

class oldstd_viewlibrary extends StatelessWidget {
  const oldstd_viewlibrary({Key? key}) : super(key: key);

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
      home: const oldstd_viewlibraryPage(title: 'Select Library', bookId: ''),
    );
  }
}

class oldstd_viewlibraryPage extends StatefulWidget {
  final String title;
  final String bookId;

  const oldstd_viewlibraryPage({
    super.key,
    required this.title,
    required this.bookId,
  });

  @override
  State<oldstd_viewlibraryPage> createState() => oldstd_viewlibraryPageState();
}

class oldstd_viewlibraryPageState extends State<oldstd_viewlibraryPage> {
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

      String apiUrl = '$urls/oldstd_viewlibrary/';
      var response = await http.post(Uri.parse(apiUrl), body: {'lid': lid});
      var jsonData = json.decode(response.body);

      if (jsonData['status'] == 'ok') {
        List<Map<String, dynamic>> tempList = [];
        for (var item in jsonData['data']) {
          tempList.add({
            'id': item['id'].toString(),
            'name': item['name'].toString(),
            'phone': item['phone'].toString(),
            'qualification': item['qualification'].toString(),
            'email': item['email'].toString(),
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
      }
    } catch (e) {
      print("Error fetching libraries: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> donateoldbook(String bookId, String libraryId, String libraryName) async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String url = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();

      final urls = Uri.parse('$url/oldstd_donatebook/');
      final response = await http.post(urls, body: {
        'lid': lid,
        'book_id': bookId,
        'library_id': libraryId,
      });

      if (response.statusCode == 200) {
        var jsonData = jsonDecode(response.body);
        if (jsonData['status'] == 'ok') {
          Fluttertoast.showToast(
            msg: 'Book donated to $libraryName successfully!',
            backgroundColor: Colors.green,
          );
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const oldstd_homePage(),
            ),
          );
        } else {
          Fluttertoast.showToast(
            msg: 'Donation failed. Please try again.',
            backgroundColor: Colors.red,
          );
        }
      } else {
        Fluttertoast.showToast(
          msg: 'Network Error',
          backgroundColor: Colors.red,
        );
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Error: ${e.toString()}',
        backgroundColor: Colors.red,
      );
    }
  }

  void _showDonateConfirmation(String libraryId, String libraryName) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF26A69A).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.library_add_rounded,
                  size: 32,
                  color: Color(0xFF26A69A),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "Donate Book?",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Are you sure you want to donate your book to $libraryName?",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text("Cancel"),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        donateoldbook(widget.bookId, libraryId, libraryName);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF26A69A),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Donate",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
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
            SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF26A69A),
                      Color(0xFF4DB6AC),
                    ],
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(32),
                    bottomRight: Radius.circular(32),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => const oldstd_homePage()),
                            );
                          },
                          icon: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.arrow_back_ios_new_rounded,
                              size: 18,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            widget.title,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      users.isEmpty ? 'No libraries found' : 'Select a library to donate',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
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
                    'Loading libraries...',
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
                    Icons.library_books_rounded,
                    size: 80,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No Libraries Available',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Libraries will appear here when available',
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
                            // Library Header
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF26A69A).withOpacity(0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.library_books_rounded,
                                    size: 24,
                                    color: Color(0xFF26A69A),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    user['name'],
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.black87,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),

                            // Library Details
                            _buildLibraryDetailItem(
                              Icons.phone_rounded,
                              'Contact',
                              user['phone'],
                            ),
                            const SizedBox(height: 12),

                            _buildLibraryDetailItem(
                              Icons.school_rounded,
                              'Qualification',
                              user['qualification'],
                            ),
                            const SizedBox(height: 12),

                            _buildLibraryDetailItem(
                              Icons.email_rounded,
                              'Email',
                              user['email'],
                            ),
                            const SizedBox(height: 20),

                            // Donate Button
                            SizedBox(
                              width: double.infinity,
                              height: 56,
                              child: ElevatedButton(
                                onPressed: () {
                                  _showDonateConfirmation(user['id'], user['name']);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF26A69A),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  elevation: 0,
                                ),
                                child: const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.library_add_rounded,
                                      size: 20,
                                      color: Colors.white,
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      "Donate to this Library",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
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

  Widget _buildLibraryDetailItem(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: const BoxDecoration(
              color: Color(0xFF26A69A),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 16,
              color: Colors.white,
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
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}