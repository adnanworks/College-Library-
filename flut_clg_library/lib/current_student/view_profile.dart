// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'edit_profile.dart';
//
// void main() {
//   runApp(const C_std_viewProfile());
// }
//
// class C_std_viewProfile extends StatelessWidget {
//   const C_std_viewProfile({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Profile',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const C_std_viewProfilePage(title: 'View Profile'),
//     );
//   }
// }
//
// class C_std_viewProfilePage extends StatefulWidget {
//   const C_std_viewProfilePage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<C_std_viewProfilePage> createState() => C_std_viewProfilePageState();
// }
//
// class C_std_viewProfilePageState extends State<C_std_viewProfilePage> {
//   C_std_viewProfilePageState() {
//     _send_data();
//   }
//
//   String name_ = "";
//   String email_ = "";
//   String department_ = "";
//   String registernumber_ = "";
//   String semester_ = "";
//   String gender_ = "";
//   String phone_ = "";
//   String photo_ = "";
//   String img_url_ = "";
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         return true;
//       },
//       child: Scaffold(
//         // appBar: AppBar(
//         //   leading: const BackButton(),
//         //   backgroundColor: Theme.of(context).colorScheme.primary,
//         //   title: Text(widget.title),
//         // ),
//         body: SingleChildScrollView(
//           padding: const EdgeInsets.all(10),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: <Widget>[
//               // 📸 Display profile image
//               if (photo_.isNotEmpty)
//                 Center(
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(75),
//                     child: Image.network(
//                       _buildImageUrl(),
//                       width: 150,
//                       height: 150,
//                       fit: BoxFit.cover,
//                       loadingBuilder: (context, child, loadingProgress) {
//                         if (loadingProgress == null) return child;
//                         return const SizedBox(
//                           width: 150,
//                           height: 150,
//                           child: Center(
//                             child: CircularProgressIndicator(),
//                           ),
//                         );
//                       },
//                       errorBuilder: (context, error, stackTrace) =>
//                       const Icon(Icons.account_circle, size: 150),
//                     ),
//                   ),
//                 )
//               else
//                 const Center(
//                   child: Icon(Icons.account_circle, size: 150),
//                 ),
//
//               const SizedBox(height: 20),
//               Padding(
//                 padding: const EdgeInsets.all(5),
//                 child: Text('Name: $name_'),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(5),
//                 child: Text('Email: $email_'),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(5),
//                 child: Text('Department: $department_'),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(5),
//                 child: Text('Register number: $registernumber_'),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(5),
//                 child: Text('Semester: $semester_'),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(5),
//                 child: Text('Gender: $gender_'),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(5),
//                 child: Text('Phone: $phone_'),
//               ),
//
//               const SizedBox(height: 20),
//               Center(
//                 child: ElevatedButton(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => const cstd_profile_editPage(),
//                       ),
//                     );
//                   },
//                   child: const Text("Edit Profile"),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   // 🔧 Helper to build proper image URL with /media/
//   String _buildImageUrl() {
//     if (img_url_.isEmpty || photo_.isEmpty) return '';
//     if (img_url_.endsWith('/')) {
//       return "${img_url_}media/$photo_";
//     } else {
//       return "$img_url_/media/$photo_";
//     }
//   }
//
//   void _send_data() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url').toString();
//     String lid = sh.getString('lid').toString();
//     String img_url = sh.getString('img_url') ?? '';
//
//     setState(() {
//       img_url_ = img_url;
//     });
//
//     final urls = Uri.parse('$url/curr_std_viewprofile/');
//     try {
//       final response = await http.post(urls, body: {
//         'lid': lid,
//       });
//
//       if (response.statusCode == 200) {
//         var data = jsonDecode(response.body);
//         if (data['status'] == 'ok') {
//           setState(() {
//             name_ = data['name'];
//             email_ = data['email'];
//             department_ = data['department'];
//             registernumber_ = data['registernumber'].toString();
//             semester_ = data['semester'];
//             gender_ = data['gender'];
//             phone_ = data['phone'];
//             photo_ = data['photo'];
//           });
//         } else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
// }
//
//
//


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'edit_profile.dart';

void main() {
  runApp(const C_std_viewProfile());
}

class C_std_viewProfile extends StatelessWidget {
  const C_std_viewProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Profile',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'Inter',
      ),
      home: const C_std_viewProfilePage(title: 'View Profile'),
    );
  }
}

class C_std_viewProfilePage extends StatefulWidget {
  const C_std_viewProfilePage({super.key, required this.title});
  final String title;

  @override
  State<C_std_viewProfilePage> createState() => C_std_viewProfilePageState();
}

class C_std_viewProfilePageState extends State<C_std_viewProfilePage> {
  C_std_viewProfilePageState() {
    _send_data();
  }

  String name_ = "";
  String email_ = "";
  String department_ = "";
  String registernumber_ = "";
  String semester_ = "";
  String gender_ = "";
  String phone_ = "";
  String photo_ = "";
  String img_url_ = "";

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return true;
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF00695C),
        body: SafeArea(
          child: Column(
            children: [

              // Container(
              //   width: double.infinity,
              //   padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 22),
              //   decoration: const BoxDecoration(
              //     gradient: LinearGradient(
              //       colors: [
              //         Color(0xFF00695C),
              //         Color(0xFF009688),
              //       ],
              //       begin: Alignment.topLeft,
              //       end: Alignment.bottomRight,
              //     ),
              //     borderRadius: BorderRadius.only(
              //       bottomLeft: Radius.circular(30),
              //       bottomRight: Radius.circular(30),
              //     ),
              //   ),
              //   child: Center(
              //     child: Text(
              //       widget.title,
              //       style: const TextStyle(
              //         fontSize: 26,
              //         fontWeight: FontWeight.w800,
              //         color: Colors.white,
              //         letterSpacing: 0.8,
              //       ),
              //     ),
              //   ),
              // ),

              Expanded(
                child: Container(
                  color: const Color(0xFF00695C),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        // Profile Card
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(28),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              // Profile Image with gradient border
                              Stack(
                                alignment: Alignment.center,
                                children: [
                                  Container(
                                    width: 140,
                                    height: 140,
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [
                                          Color(0xFF00695C),
                                          Color(0xFF26A69A),
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ),
                                      borderRadius: BorderRadius.circular(70),
                                    ),
                                    padding: const EdgeInsets.all(4),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(67),
                                      child: photo_.isNotEmpty
                                          ? Image.network(
                                        _buildImageUrl(),
                                        width: 134,
                                        height: 134,
                                        fit: BoxFit.cover,
                                        loadingBuilder:
                                            (context, child, loadingProgress) {
                                          if (loadingProgress == null) return child;
                                          return Container(
                                            width: 134,
                                            height: 134,
                                            decoration: BoxDecoration(
                                              color: Colors.grey[200],
                                              borderRadius:
                                              BorderRadius.circular(67),
                                            ),
                                            child: Center(
                                              child: CircularProgressIndicator(
                                                value: loadingProgress
                                                    .expectedTotalBytes !=
                                                    null
                                                    ? loadingProgress
                                                    .cumulativeBytesLoaded /
                                                    loadingProgress
                                                        .expectedTotalBytes!
                                                    : null,
                                                color: const Color(0xFF00695C),
                                              ),
                                            ),
                                          );
                                        },
                                        errorBuilder: (context, error, stackTrace) =>
                                            Container(
                                              width: 134,
                                              height: 134,
                                              decoration: BoxDecoration(
                                                color: Colors.grey[200],
                                                borderRadius:
                                                BorderRadius.circular(67),
                                              ),
                                              child: Icon(
                                                Icons.person,
                                                size: 60,
                                                color: Colors.grey[400],
                                              ),
                                            ),
                                      )
                                          : Container(
                                        width: 134,
                                        height: 134,
                                        decoration: BoxDecoration(
                                          color: Colors.grey[200],
                                          borderRadius:
                                          BorderRadius.circular(67),
                                        ),
                                        child: Icon(
                                          Icons.person,
                                          size: 60,
                                          color: Colors.grey[400],
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 4,
                                    right: 4,
                                    child: Container(
                                      width: 36,
                                      height: 36,
                                      decoration: BoxDecoration(
                                        gradient: const LinearGradient(
                                          colors: [
                                            Color(0xFF00695C),
                                            Color(0xFF26A69A),
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                        borderRadius: BorderRadius.circular(18),
                                        border:
                                        Border.all(color: Colors.white, width: 3),
                                      ),
                                      child: const Icon(
                                        Icons.photo_camera,
                                        size: 18,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 24),

                              // Name with verified badge
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    name_.isNotEmpty ? name_ : 'Loading...',
                                    style: const TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [
                                          Color(0xFF00796B),
                                          Color(0xFF4DB6AC),
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(Icons.verified,
                                            size: 16, color: Colors.white),
                                        SizedBox(width: 4),
                                        Text(
                                          'Student',
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 8),

                              Text(
                                email_.isNotEmpty ? email_ : 'Loading email...',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey[600],
                                  fontWeight: FontWeight.w500,
                                ),
                              ),

                              const SizedBox(height: 32),

                              // Profile Details
                              _buildDetailItem(
                                icon: Icons.badge_rounded,
                                title: 'Register Number',
                                value: registernumber_.isNotEmpty
                                    ? registernumber_
                                    : '--',
                              ),
                              _buildDetailItem(
                                icon: Icons.school_rounded,
                                title: 'Department',
                                value: department_.isNotEmpty
                                    ? department_
                                    : '--',
                              ),
                              _buildDetailItem(
                                icon: Icons.library_books_rounded,
                                title: 'Semester',
                                value:
                                semester_.isNotEmpty ? semester_ : '--',
                              ),
                              _buildDetailItem(
                                icon: Icons.people_rounded,
                                title: 'Gender',
                                value: gender_.isNotEmpty ? gender_ : '--',
                              ),
                              _buildDetailItem(
                                icon: Icons.phone_rounded,
                                title: 'Phone',
                                value: phone_.isNotEmpty ? phone_ : '--',
                                isLast: true,
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 32),

                        // Edit Profile Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                  const cstd_profile_editPage(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: const Color(0xFF00695C),
                              elevation: 5,
                              shadowColor: Colors.black.withOpacity(0.3),
                              padding:
                              const EdgeInsets.symmetric(vertical: 18),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.edit_rounded, size: 22),
                                SizedBox(width: 10),
                                Text(
                                  "Edit Profile",
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w700,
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
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem({
    required IconData icon,
    required String title,
    required String value,
    bool isLast = false,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: isLast ? 0 : 20),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF00695C),
                  Color(0xFF26A69A),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              icon,
              size: 22,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 17,
                    color: Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _buildImageUrl() {
    if (img_url_.isEmpty || photo_.isEmpty) return '';
    if (img_url_.endsWith('/')) {
      return "${img_url_}media/$photo_";
    } else {
      return "$img_url_/media/$photo_";
    }
  }

  void _send_data() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String lid = sh.getString('lid').toString();
    String img_url = sh.getString('img_url') ?? '';

    setState(() {
      img_url_ = img_url;
    });

    final urls = Uri.parse('$url/curr_std_viewprofile/');
    try {
      final response = await http.post(urls, body: {
        'lid': lid,
      });

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        if (data['status'] == 'ok') {
          setState(() {
            name_ = data['name'];
            email_ = data['email'];
            department_ = data['department'];
            registernumber_ = data['registernumber'].toString();
            semester_ = data['semester'];
            gender_ = data['gender'];
            phone_ = data['phone'];
            photo_ = data['photo'];
          });
        } else {
          Fluttertoast.showToast(
            msg: 'Not Found',
            backgroundColor: Colors.redAccent,
            textColor: Colors.white,
            gravity: ToastGravity.BOTTOM,
          );
        }
      } else {
        Fluttertoast.showToast(
          msg: 'Network Error',
          backgroundColor: Colors.redAccent,
          textColor: Colors.white,
          gravity: ToastGravity.BOTTOM,
        );
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Connection Failed',
        backgroundColor: Colors.redAccent,
        textColor: Colors.white,
        gravity: ToastGravity.BOTTOM,
      );
    }
  }
}
