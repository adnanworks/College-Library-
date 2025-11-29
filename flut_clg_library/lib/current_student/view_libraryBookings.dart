//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'home.dart';
//
//
// void main() {
//   runApp(const cstd_viewLibraryBooking());
// }
//
// class cstd_viewLibraryBooking extends StatelessWidget {
//   const cstd_viewLibraryBooking({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Reply',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: const Color.fromARGB(255, 18, 82, 98),
//         ),
//         useMaterial3: true,
//       ),
//       home: const cstd_viewLibraryBookingPage(title: 'View Bookings '),
//     );
//   }
// }
//
// class cstd_viewLibraryBookingPage extends StatefulWidget {
//   const cstd_viewLibraryBookingPage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<cstd_viewLibraryBookingPage> createState() =>
//       cstd_viewLibraryBookingPageState();
// }
//
// class cstd_viewLibraryBookingPageState extends State<cstd_viewLibraryBookingPage> {
//   cstd_viewLibraryBookingPageState() {
//     viewreply();
//   }
//
//   List<String> id_ = <String>[];
//   List<String> book_ = <String>[];
//   List<String> author_ = <String>[];
//   List<String> language_ = <String>[];
//   List<String> date_ = <String>[];
//   List<String> status_ = <String>[];
//
//   Future<void> viewreply() async {
//     List<String> id = <String>[];
//     List<String> book = <String>[];
//     List<String> author = <String>[];
//     List<String> language = <String>[];
//     List<String> date = <String>[];
//     List<String> status = <String>[];
//
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url').toString();
//       String lid = sh.getString('lid').toString();
//       String url = '$urls/cstd_view_libraryBooking/';
//
//       var data = await http.post(Uri.parse(url), body: {'lid': lid});
//       var jsondata = json.decode(data.body);
//       String statuss = jsondata['status'];
//
//       var arr = jsondata["data"];
//
//       print(arr.length);
//
//       for (int i = 0; i < arr.length; i++) {
//         id.add(arr[i]['id'].toString());
//         date.add(arr[i]['date'].toString());
//         status.add(arr[i]['status'].toString());
//         book.add(arr[i]['book'].toString());
//         author.add(arr[i]['author'].toString());
//         language.add(arr[i]['language'].toString());
//       }
//
//       setState(() {
//         id_ = id;
//         date_ = date;
//         book_ = book;
//         author_ = author;
//         language_ = language;
//         status_ = status;
//       });
//
//       print(statuss);
//     } catch (e) {
//       print("Error ------------------- " + e.toString());
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         return true;
//       },
//       child: Scaffold(
//         appBar: AppBar(
//           leading: BackButton(
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (context) => Cstd_homePage()),
//               );
//             },
//           ),
//           backgroundColor: Theme.of(context).colorScheme.primary,
//           title: Text(widget.title),
//         ),
//         body: ListView.builder(
//           physics: const BouncingScrollPhysics(),
//           itemCount: id_.length,
//           itemBuilder: (BuildContext context, int index) {
//             return ListTile(
//               onLongPress: () {
//                 print("long press" + index.toString());
//               },
//               title: Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Column(
//                   children: [
//                     Card(
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Padding(
//                                 padding: const EdgeInsets.all(5),
//                                 child: Text("Date: " + date_[index]),
//                               ),
//                               Padding(
//                                 padding: const EdgeInsets.all(5),
//                                 child: Text("Book: " + book_[index]),
//                               ),
//                               Padding(
//                                 padding: const EdgeInsets.all(5),
//                                 child: Text("Author: " + author_[index]),
//                               ),
//                               Padding(
//                                 padding: const EdgeInsets.all(5),
//                                 child: Text("Language: " + language_[index]),
//                               ),
//                               Padding(
//                                 padding: const EdgeInsets.all(5),
//                                 child: Text("Status: " + status_[index]),
//                               ),
//                             ],
//                           ),
//                           // Show button only if status is 'Accepted'
//                           // if (status_[index] == 'Accepted')
//                             // ElevatedButton(
//                             //   onPressed: () async {
//                             //     SharedPreferences sh = await SharedPreferences.getInstance();
//                             //     sh.setString('bid', id_[index].toString());
//                             //     Navigator.push(
//                             //       context,
//                             //       MaterialPageRoute(
//                             //         builder: (context) =>
//                             //             view_prescriptionPage(title: ''),
//                             //       ),
//                             //     );
//                             //   },
//                             //   style: ElevatedButton.styleFrom(
//                             //     padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
//                             //     backgroundColor: Colors.blue,
//                             //   ),
//                             //   child: const Text(
//                             //     'View Prescription',
//                             //     style: TextStyle(color: Colors.white, fontSize: 16),
//                             //   ),
//                             // ),
//                         ],
//                       ),
//                       elevation: 8,
//                       margin: const EdgeInsets.all(10),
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


import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import 'home.dart';

void main() {
  runApp(const cstd_viewLibraryBooking());
}

class cstd_viewLibraryBooking extends StatelessWidget {
  const cstd_viewLibraryBooking({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Reply',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 18, 82, 98),
        ),
        useMaterial3: true,
      ),
      home: const cstd_viewLibraryBookingPage(title: 'View Bookings'),
    );
  }
}

class cstd_viewLibraryBookingPage extends StatefulWidget {
  const cstd_viewLibraryBookingPage({super.key, required this.title});

  final String title;

  @override
  State<cstd_viewLibraryBookingPage> createState() =>
      cstd_viewLibraryBookingPageState();
}

class cstd_viewLibraryBookingPageState extends State<cstd_viewLibraryBookingPage> {
  cstd_viewLibraryBookingPageState() {
    viewreply();
  }

  List<String> id_ = <String>[];
  List<String> book_ = <String>[];
  List<String> author_ = <String>[];
  List<String> language_ = <String>[];
  List<String> date_ = <String>[];
  List<String> status_ = <String>[];

  Future<void> viewreply() async {
    List<String> id = <String>[];
    List<String> book = <String>[];
    List<String> author = <String>[];
    List<String> language = <String>[];
    List<String> date = <String>[];
    List<String> status = <String>[];

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String url = '$urls/cstd_view_libraryBooking/';

      var data = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(data.body);
      String statuss = jsondata['status'];

      var arr = jsondata["data"];

      print(arr.length);

      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['id'].toString());
        date.add(arr[i]['date'].toString());
        status.add(arr[i]['status'].toString());
        book.add(arr[i]['book'].toString());
        author.add(arr[i]['author'].toString());
        language.add(arr[i]['language'].toString());
      }

      setState(() {
        id_ = id;
        date_ = date;
        book_ = book;
        author_ = author;
        language_ = language;
        status_ = status;
      });

      print(statuss);
    } catch (e) {
      print("Error ------------------- " + e.toString());
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'rejected':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
        return Icons.check_circle;
      case 'pending':
        return Icons.pending;
      case 'rejected':
        return Icons.cancel;
      default:
        return Icons.help;
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return true;
      },
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        // appBar: AppBar(
        //   // leading: IconButton(
        //   //   icon: Container(
        //   //     padding: const EdgeInsets.all(8),
        //   //     decoration: BoxDecoration(
        //   //       color: Colors.white.withOpacity(0.2),
        //   //       shape: BoxShape.circle,
        //   //     ),
        //   //     child: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
        //   //   ),
        //   //   onPressed: () {
        //   //     Navigator.push(
        //   //       context,
        //   //       MaterialPageRoute(builder: (context) => Cstd_homePage()),
        //   //     );
        //   //   },
        //   // ),
        //   backgroundColor: Theme.of(context).colorScheme.primary,
        //   title: Text(
        //     widget.title,
        //     style: const TextStyle(
        //       fontWeight: FontWeight.w600,
        //       fontSize: 20,
        //     ),
        //   ),
        //   centerTitle: true,
        //   elevation: 0,
        // ),
        body: id_.isEmpty
            ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.menu_book_rounded,
                size: 80,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 16),
              Text(
                'No Bookings Found',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Your library bookings will appear here',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
        )
            : RefreshIndicator(
          onRefresh: viewreply,
          child: ListView.builder(
            physics: const BouncingScrollPhysics(),
            itemCount: id_.length,
            itemBuilder: (BuildContext context, int index) {
              return Container(
                margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                child: Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.white,
                          Colors.grey[50]!,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Status Badge
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: _getStatusColor(status_[index])
                                      .withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: _getStatusColor(status_[index])
                                        .withOpacity(0.3),
                                    width: 1,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      _getStatusIcon(status_[index]),
                                      size: 16,
                                      color: _getStatusColor(status_[index]),
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      status_[index],
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: _getStatusColor(status_[index]),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                date_[index],
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // Book Details
                          _buildDetailItem(
                            Icons.book_rounded,
                            'Book',
                            book_[index],
                          ),
                          const SizedBox(height: 12),

                          _buildDetailItem(
                            Icons.person_rounded,
                            'Author',
                            author_[index],
                          ),
                          const SizedBox(height: 12),

                          _buildDetailItem(
                            Icons.language_rounded,
                            'Language',
                            language_[index],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: 16,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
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
    );
  }
}