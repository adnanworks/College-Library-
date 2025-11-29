//
//
//
// import 'dart:convert';
// import 'package:flut_college_library/old_student/viewlibrary_donatebook.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// import 'edit_oldbook.dart';
// import 'home.dart';
//
// void main() {
//   runApp(const oldstd_viewbook());
// }
//
// class oldstd_viewbook extends StatelessWidget {
//   const oldstd_viewbook({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: oldstd_viewbookPage(title: 'View your Books'),
//     );
//   }
// }
//
// class oldstd_viewbookPage extends StatefulWidget {
//   const oldstd_viewbookPage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<oldstd_viewbookPage> createState() => oldstd_viewbookPageState();
// }
//
// class oldstd_viewbookPageState extends State<oldstd_viewbookPage> {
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
//       String imgUrl = sh.getString('img_url').toString();
//
//       String apiUrl = '$urls/oldstd_viewaddedbook/';
//       var response = await http.post(Uri.parse(apiUrl), body: {'lid': lid});
//       var jsonData = json.decode(response.body);
//
//       if (jsonData['status'] == 'ok') {
//         List<Map<String, dynamic>> tempList = [];
//         for (var item in jsonData['data']) {
//           tempList.add({
//             'id': item['id'].toString(),
//             'name': item['name'].toString(),
//             'price': item['price'].toString(),
//             'details': item['details'].toString(),
//             'language': item['language'].toString(),
//             'establishedyear': item['establishedyear'].toString(),
//             'photo': imgUrl + item['photo'].toString(),
//           });
//         }
//         setState(() {
//           users = tempList;
//         });
//       } else {
//         setState(() {
//           users = [];
//         });
//       }
//     } catch (e) {
//       print("Error fetching Books: $e");
//     }
//   }
//
//
//   Future<void> deleteBook(String id) async {
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url') ?? '';
//
//       var request =
//       http.MultipartRequest('POST', Uri.parse('$urls/oldstd_delete_book/'));
//       request.fields['id'] = id;
//
//       var response = await request.send();
//       var res = await http.Response.fromStream(response);
//       var jsonData = json.decode(res.body);
//
//       if (jsonData['status'] == 'ok') {
//         Fluttertoast.showToast(
//           msg: jsonData['message'] ?? 'Book deleted successfully',
//           backgroundColor: Colors.green,
//         );
//         await viewUsers(); // refresh list
//       } else {
//         Fluttertoast.showToast(
//           msg: 'Delete failed. Try again.',
//           backgroundColor: Colors.red,
//         );
//       }
//     } catch (e) {
//       Fluttertoast.showToast(
//         msg: 'Error: ${e.toString()}',
//         backgroundColor: Colors.red,
//       );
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
//                     Image.network(
//                       "${user['photo']}",
//                       width: 100,
//                       height: 100,
//                       fit: BoxFit.cover,
//                       loadingBuilder: (context, child, progress) {
//                         if (progress == null) return child;
//                         return Center(
//                           child: CircularProgressIndicator(
//                             value: progress.expectedTotalBytes != null
//                                 ? progress.cumulativeBytesLoaded /
//                                 progress.expectedTotalBytes!
//                                 : null,
//                           ),
//                         );
//                       },
//                       errorBuilder: (context, error, stackTrace) {
//                         return const Icon(
//                           Icons.book,
//                           color: Colors.grey,
//                           size: 50,
//                         );
//                       },
//                     ),
//                     const SizedBox(height: 8),
//                     Text("Price: ${user['price']}"),
//                     Text("Details: ${user['details']}"),
//                     Text("Language: ${user['language']}"),
//                     Text("Established Year: ${user['establishedyear']}"),
//                     const SizedBox(height: 10),
//
//
//                     SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton(
//                         onPressed: () async {
//                           SharedPreferences sh =
//                           await SharedPreferences.getInstance();
//                           sh.setString('id', user['id']);
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) =>
//                               const oldstd_editbookPage(),
//                             ),
//                           );
//                         },
//                         style: ElevatedButton.styleFrom(
//                           padding:
//                           const EdgeInsets.symmetric(vertical: 15),
//                           backgroundColor: Colors.blue,
//                         ),
//                         child: const Text(
//                           'Edit Details',
//                           style: TextStyle(
//                               color: Colors.white, fontSize: 16),
//                         ),
//                       ),
//                     ),
//
//                     const SizedBox(height: 10),
//
//
//                     SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton(
//                         onPressed: () async {
//                           // Navigate to library selection and pass bookId
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) => oldstd_viewlibraryPage(
//                                 title: 'Select Library',
//                                 bookId: user['id'], //
//                               ),
//                             ),
//                           );
//                         },
//                         style: ElevatedButton.styleFrom(
//                           padding:
//                           const EdgeInsets.symmetric(vertical: 15),
//                           backgroundColor: Colors.green,
//                         ),
//                         child: const Text(
//                           'Donate to Library',
//                           style: TextStyle(
//                               color: Colors.white, fontSize: 16),
//                         ),
//                       ),
//                     ),
//
//                     const SizedBox(height: 10),
//
//
//                     SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton(
//                         onPressed: () async {
//                           showDialog(
//                             context: context,
//                             builder: (context) => AlertDialog(
//                               title: const Text("Confirm Delete"),
//                               content: const Text(
//                                   "Are you sure you want to delete this book?"),
//                               actions: [
//                                 TextButton(
//                                   onPressed: () =>
//                                       Navigator.pop(context),
//                                   child: const Text("Cancel"),
//                                 ),
//                                 TextButton(
//                                   onPressed: () {
//                                     Navigator.pop(context);
//                                     deleteBook(user['id']);
//                                   },
//                                   child: const Text(
//                                     "Delete",
//                                     style: TextStyle(color: Colors.red),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           );
//                         },
//                         style: ElevatedButton.styleFrom(
//                           padding:
//                           const EdgeInsets.symmetric(vertical: 15),
//                           backgroundColor: Colors.red,
//                         ),
//                         child: const Text(
//                           'Delete Book',
//                           style: TextStyle(
//                               color: Colors.white, fontSize: 16),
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
import 'package:flut_college_library/old_student/viewlibrary_donatebook.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import 'edit_oldbook.dart';
import 'home.dart';

void main() {
  runApp(const oldstd_viewbook());
}

class oldstd_viewbook extends StatelessWidget {
  const oldstd_viewbook({Key? key}) : super(key: key);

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
      home: const oldstd_viewbookPage(title: 'Your Books'),
    );
  }
}

class oldstd_viewbookPage extends StatefulWidget {
  const oldstd_viewbookPage({super.key, required this.title});
  final String title;

  @override
  State<oldstd_viewbookPage> createState() => oldstd_viewbookPageState();
}

class oldstd_viewbookPageState extends State<oldstd_viewbookPage> {
  List<Map<String, dynamic>> users = [];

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
      String imgUrl = sh.getString('img_url').toString();

      String apiUrl = '$urls/oldstd_viewaddedbook/';
      var response = await http.post(Uri.parse(apiUrl), body: {'lid': lid});
      var jsonData = json.decode(response.body);

      if (jsonData['status'] == 'ok') {
        List<Map<String, dynamic>> tempList = [];
        for (var item in jsonData['data']) {
          tempList.add({
            'id': item['id'].toString(),
            'name': item['name'].toString(),
            'price': item['price'].toString(),
            'details': item['details'].toString(),
            'language': item['language'].toString(),
            'establishedyear': item['establishedyear'].toString(),
            'photo': imgUrl + item['photo'].toString(),
          });
        }
        setState(() {
          users = tempList;
        });
      } else {
        setState(() {
          users = [];
        });
      }
    } catch (e) {
      print("Error fetching Books: $e");
    }
  }

  Future<void> deleteBook(String id) async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url') ?? '';

      var request =
      http.MultipartRequest('POST', Uri.parse('$urls/oldstd_delete_book/'));
      request.fields['id'] = id;

      var response = await request.send();
      var res = await http.Response.fromStream(response);
      var jsonData = json.decode(res.body);

      if (jsonData['status'] == 'ok') {
        Fluttertoast.showToast(
          msg: jsonData['message'] ?? 'Book deleted successfully',
          backgroundColor: Colors.green,
        );
        await viewUsers(); // refresh list
      } else {
        Fluttertoast.showToast(
          msg: 'Delete failed. Try again.',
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

  void _showDeleteDialog(String bookId, String bookName) {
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
                  color: Colors.red.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.delete_forever_rounded,
                  size: 32,
                  color: Colors.red,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "Delete Book?",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Are you sure you want to delete \"$bookName\"?",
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
                        deleteBook(bookId);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Delete",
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
                      users.isEmpty ? 'No books added' : '${users.length} book${users.length == 1 ? '' : 's'} in your collection',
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
            users.isEmpty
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
                    'No Books Added',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Your added books will appear here',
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
                            // Book Image and Basic Info
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Book Cover
                                Container(
                                  width: 80,
                                  height: 100,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.1),
                                        blurRadius: 8,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.network(
                                      user['photo'],
                                      fit: BoxFit.cover,
                                      loadingBuilder: (context, child, progress) {
                                        if (progress == null) return child;
                                        return Container(
                                          decoration: BoxDecoration(
                                            color: Colors.grey[200],
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: const Center(
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              valueColor: AlwaysStoppedAnimation<Color>(
                                                  Color(0xFF26A69A)),
                                            ),
                                          ),
                                        );
                                      },
                                      errorBuilder: (context, error, stackTrace) {
                                        return Container(
                                          decoration: BoxDecoration(
                                            color: Colors.grey[200],
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: const Icon(
                                            Icons.book_rounded,
                                            size: 40,
                                            color: Colors.grey,
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                // Book Details
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        user['name'],
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.black87,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFFFF8E1),
                                          borderRadius: BorderRadius.circular(16),
                                          border: Border.all(
                                            color: const Color(0xFFFFD54F),
                                            width: 1,
                                          ),
                                        ),
                                        child: Text(
                                          '₹${user['price']}',
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w700,
                                            color: Color(0xFFF57C00),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),

                            // Book Details
                            _buildDetailItem(
                              Icons.description_rounded,
                              'Description',
                              user['details'],
                            ),
                            const SizedBox(height: 12),

                            Row(
                              children: [
                                Expanded(
                                  child: _buildDetailItem(
                                    Icons.language_rounded,
                                    'Language',
                                    user['language'],
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: _buildDetailItem(
                                    Icons.calendar_today_rounded,
                                    'Published',
                                    user['establishedyear'],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),

                            // Action Buttons
                            Row(
                              children: [
                                Expanded(
                                  child: _buildActionButton(
                                    icon: Icons.edit_rounded,
                                    label: 'Edit',
                                    color: const Color(0xFF2196F3),
                                    onTap: () async {
                                      SharedPreferences sh = await SharedPreferences.getInstance();
                                      sh.setString('id', user['id']);
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const oldstd_editbookPage(),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _buildActionButton(
                                    icon: Icons.library_add_rounded,
                                    label: 'Donate',
                                    color: const Color(0xFF4CAF50),
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => oldstd_viewlibraryPage(
                                            title: 'Select Library',
                                            bookId: user['id'],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _buildActionButton(
                                    icon: Icons.delete_rounded,
                                    label: 'Delete',
                                    color: Colors.red,
                                    onTap: () {
                                      _showDeleteDialog(user['id'], user['name']);
                                    },
                                  ),
                                ),
                              ],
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

  Widget _buildDetailItem(IconData icon, String label, String value) {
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
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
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
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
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
            size: 16,
            color: Colors.white,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}