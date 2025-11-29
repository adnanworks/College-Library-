//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'chat.dart';
// import 'home.dart';
//
//
// void main() {
//   runApp(const cstd_viewoldbookrequest());
// }
//
// class cstd_viewoldbookrequest extends StatelessWidget {
//   const cstd_viewoldbookrequest({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Bookings',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: const Color.fromARGB(255, 18, 82, 98),
//         ),
//         useMaterial3: true,
//       ),
//       home: const cstd_viewoldbookrequestPage(title: 'View Bookings '),
//     );
//   }
// }
//
// class cstd_viewoldbookrequestPage extends StatefulWidget {
//   const cstd_viewoldbookrequestPage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<cstd_viewoldbookrequestPage> createState() =>
//       cstd_viewoldbookrequestPageState();
// }
//
// class cstd_viewoldbookrequestPageState extends State<cstd_viewoldbookrequestPage> {
//   cstd_viewoldbookrequestPageState() {
//     viewreply();
//   }
//
//   List<String> id_ = <String>[];
//   List<String> oid_ = <String>[];
//   List<String> book_ = <String>[];
//   List<String> price_ = <String>[];
//   List<String> language_ = <String>[];
//   List<String> details_ = <String>[];
//   List<String> date_ = <String>[];
//   List<String> status_ = <String>[];
//
//   Future<void> viewreply() async {
//     List<String> id = <String>[];
//     List<String> oid = <String>[];
//     List<String> book = <String>[];
//     List<String> price = <String>[];
//     List<String> language = <String>[];
//     List<String> details = <String>[];
//     List<String> date = <String>[];
//     List<String> status = <String>[];
//
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url').toString();
//       String lid = sh.getString('lid').toString();
//       String url = '$urls/cstd_view_oldbookrequests/';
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
//         oid.add(arr[i]['oid'].toString());
//         date.add(arr[i]['date'].toString());
//         status.add(arr[i]['status'].toString());
//         book.add(arr[i]['book'].toString());
//         price.add(arr[i]['price'].toString());
//         details.add(arr[i]['details'].toString());
//         language.add(arr[i]['language'].toString());
//       }
//
//       setState(() {
//         id_ = id;
//         oid_ = oid;
//         date_ = date;
//         book_ = book;
//         price_ = price;
//         language_ = language;
//         details_ = details;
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
//                                 child: Text("Price: " + price_[index]),
//                               ),
//                               Padding(
//                                 padding: const EdgeInsets.all(5),
//                                 child: Text("Language: " + language_[index]),
//                               ),
//                               Padding(
//                                 padding: const EdgeInsets.all(5),
//                                 child: Text("Details: " + details_[index]),
//                               ),Padding(
//                                 padding: const EdgeInsets.all(5),
//                                 child: Text("Status: " + status_[index]),
//                               ),
//                             ],
//                           ),
//                           ElevatedButton(
//                             onPressed: () async {
//                               SharedPreferences sh = await SharedPreferences.getInstance();
//                               sh.setString('oid', oid_[index].toString());
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) =>
//                                       new_to_old_chatPage(title: ''),
//                                 ),
//                               );
//                             },
//                             style: ElevatedButton.styleFrom(
//                               padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
//                               backgroundColor: Colors.blue,
//                             ),
//                             child: const Text(
//                               'Chat ',
//                               style: TextStyle(color: Colors.white, fontSize: 16),
//                             ),
//                           ),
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

import 'chat.dart';
import 'home.dart';

void main() {
  runApp(const cstd_viewoldbookrequest());
}

class cstd_viewoldbookrequest extends StatelessWidget {
  const cstd_viewoldbookrequest({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Bookings',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF26A69A),
        ),
        useMaterial3: true,
      ),
      home: const cstd_viewoldbookrequestPage(title: 'Book Requests'),
    );
  }
}

class cstd_viewoldbookrequestPage extends StatefulWidget {
  const cstd_viewoldbookrequestPage({super.key, required this.title});

  final String title;

  @override
  State<cstd_viewoldbookrequestPage> createState() =>
      cstd_viewoldbookrequestPageState();
}

class cstd_viewoldbookrequestPageState extends State<cstd_viewoldbookrequestPage> {
  cstd_viewoldbookrequestPageState() {
    viewreply();
  }

  List<String> id_ = <String>[];
  List<String> oid_ = <String>[];
  List<String> oldname_ = <String>[];
  List<String> book_ = <String>[];
  List<String> price_ = <String>[];
  List<String> language_ = <String>[];
  List<String> details_ = <String>[];
  List<String> date_ = <String>[];
  List<String> status_ = <String>[];

  Future<void> viewreply() async {
    List<String> id = <String>[];
    List<String> oid = <String>[];
    List<String> oldname = <String>[];
    List<String> book = <String>[];
    List<String> price = <String>[];
    List<String> language = <String>[];
    List<String> details = <String>[];
    List<String> date = <String>[];
    List<String> status = <String>[];

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String url = '$urls/cstd_view_oldbookrequests/';

      var data = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(data.body);
      String statuss = jsondata['status'];

      var arr = jsondata["data"];

      print(arr.length);

      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['id'].toString());
        oid.add(arr[i]['oid'].toString());
        oldname.add(arr[i]['oldname'].toString());
        date.add(arr[i]['date'].toString());
        status.add(arr[i]['status'].toString());
        book.add(arr[i]['book'].toString());
        price.add(arr[i]['price'].toString());
        details.add(arr[i]['details'].toString());
        language.add(arr[i]['language'].toString());
      }

      setState(() {
        id_ = id;
        oid_ = oid;
        oldname_ = oldname;
        date_ = date;
        book_ = book;
        price_ = price;
        language_ = language;
        details_ = details;
        status_ = status;
      });

      print(statuss);
    } catch (e) {
      print("Error ------------------- " + e.toString());
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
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
      case 'approved':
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
        backgroundColor: const Color(0xFFF7FDFC),
        body: id_.isEmpty
            ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.book_rounded,
                size: 80,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 16),
              Text(
                'No Book Requests',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Your book requests will appear here',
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
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // Header

              // Content
              SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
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
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: _getStatusColor(status_[index]).withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                        color: _getStatusColor(status_[index]).withOpacity(0.3),
                                        width: 1,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          _getStatusIcon(status_[index]),
                                          size: 14,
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
                              _buildDetailItem(
                                Icons.book_rounded,
                                'Book Title',
                                book_[index],
                              ),
                              _buildDetailItem(
                                Icons.book_rounded,
                                'Student name',
                                oldname_[index],
                              ),
                              const SizedBox(height: 12),

                              _buildDetailItem(
                                Icons.attach_money_rounded,
                                'Price',
                                '₹${price_[index]}',
                              ),
                              const SizedBox(height: 12),

                              _buildDetailItem(
                                Icons.language_rounded,
                                'Language',
                                language_[index],
                              ),
                              const SizedBox(height: 12),

                              // Details Section
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE0F2F1),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: const Color(0xFFB2DFDB),
                                    width: 1,
                                  ),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: const BoxDecoration(
                                        color: Color(0xFF26A69A),
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.description_rounded,
                                        size: 18,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Additional Details',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey[700],
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            details_[index],
                                            style: const TextStyle(
                                              fontSize: 14,
                                              color: Colors.black87,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),

                              // Chat Button
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () async {
                                    SharedPreferences sh = await SharedPreferences.getInstance();
                                    sh.setString('oid', oid_[index].toString());
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            new_to_old_chatPage(title: ''),
                                      ),
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF26A69A),
                                    padding: const EdgeInsets.symmetric(vertical: 16),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    elevation: 0,
                                  ),
                                  child: const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.chat_rounded,
                                        size: 20,
                                        color: Colors.white,
                                      ),
                                      SizedBox(width: 8),
                                      Text(
                                        'Start Chat',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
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
                  childCount: id_.length,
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

  Widget _buildDetailItem(IconData icon, String label, String value) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFFE0F2F1),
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