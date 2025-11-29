// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'edit profile.dart';
//
//
//
// void main() {
//   runApp(const old_std_viewProfile());
// }
//
// class old_std_viewProfile extends StatelessWidget {
//   const old_std_viewProfile({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Profile',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const old_std_viewProfilePage(title: 'View Profile'),
//     );
//   }
// }
//
// class old_std_viewProfilePage extends StatefulWidget {
//   const old_std_viewProfilePage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<old_std_viewProfilePage> createState() => old_std_viewProfilePageState();
// }
//
// class old_std_viewProfilePageState extends State<old_std_viewProfilePage> {
//   old_std_viewProfilePageState() {
//     _send_data();
//   }
//
//   String name_ = "";
//   String email_ = "";
//   String department_ = "";
//   String registernumber_ = "";
//   String passout_ = "";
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
//         appBar: AppBar(
//           leading: const BackButton(),
//           backgroundColor: Theme.of(context).colorScheme.primary,
//           title: Text(widget.title),
//         ),
//         body: SingleChildScrollView(
//           padding: const EdgeInsets.all(10),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: <Widget>[
//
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
//                 child: Text('Passout: $passout_'),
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
//                         builder: (context) => const oldstd_profile_editPage(),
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
//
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
//     // String oid = sh.getString('oid').toString();
//     String img_url = sh.getString('img_url') ?? '';
//
//     setState(() {
//       img_url_ = img_url;
//     });
//
//     final urls = Uri.parse('$url/old_std_viewprofile/');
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
//             passout_ = data['passout'];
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

import 'edit profile.dart';
import 'home.dart';

void main() {
  runApp(const old_std_viewProfile());
}

class old_std_viewProfile extends StatelessWidget {
  const old_std_viewProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Profile',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF26A69A),
        ),
        useMaterial3: true,
      ),
      home: const old_std_viewProfilePage(title: 'My Profile'),
    );
  }
}

class old_std_viewProfilePage extends StatefulWidget {
  const old_std_viewProfilePage({super.key, required this.title});
  final String title;

  @override
  State<old_std_viewProfilePage> createState() => old_std_viewProfilePageState();
}

class old_std_viewProfilePageState extends State<old_std_viewProfilePage> {
  old_std_viewProfilePageState() {
    _send_data();
  }

  String name_ = "";
  String email_ = "";
  String department_ = "";
  String registernumber_ = "";
  String passout_ = "";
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
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            // Profile Content
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Material(
                  borderRadius: BorderRadius.circular(24),
                  elevation: 2,
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        // Profile Picture
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFF26A69A),
                              width: 3,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(60),
                            child: photo_.isNotEmpty
                                ? Image.network(
                              _buildImageUrl(),
                              fit: BoxFit.cover,
                              loadingBuilder: (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return Container(
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFE0F2F1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Center(
                                    child: CircularProgressIndicator(
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                          Color(0xFF26A69A)),
                                    ),
                                  ),
                                );
                              },
                              errorBuilder: (context, error, stackTrace) =>
                                  Container(
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFE0F2F1),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.person_rounded,
                                      size: 50,
                                      color: Color(0xFF26A69A),
                                    ),
                                  ),
                            )
                                : Container(
                              decoration: const BoxDecoration(
                                color: Color(0xFFE0F2F1),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.person_rounded,
                                size: 50,
                                color: Color(0xFF26A69A),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Profile Details
                        _buildProfileDetailItem(
                          icon: Icons.person_rounded,
                          label: 'Full Name',
                          value: name_.isNotEmpty ? name_ : 'Not available',
                        ),
                        const SizedBox(height: 16),

                        _buildProfileDetailItem(
                          icon: Icons.email_rounded,
                          label: 'Email Address',
                          value: email_.isNotEmpty ? email_ : 'Not available',
                        ),
                        const SizedBox(height: 16),

                        _buildProfileDetailItem(
                          icon: Icons.school_rounded,
                          label: 'Department',
                          value: department_.isNotEmpty ? department_ : 'Not available',
                        ),
                        const SizedBox(height: 16),

                        _buildProfileDetailItem(
                          icon: Icons.badge_rounded,
                          label: 'Register Number',
                          value: registernumber_.isNotEmpty ? registernumber_ : 'Not available',
                        ),
                        const SizedBox(height: 16),

                        _buildProfileDetailItem(
                          icon: Icons.calendar_today_rounded,
                          label: 'Passout Year',
                          value: passout_.isNotEmpty ? passout_ : 'Not available',
                        ),
                        const SizedBox(height: 16),

                        _buildProfileDetailItem(
                          icon: Icons.people_rounded,
                          label: 'Gender',
                          value: gender_.isNotEmpty ? gender_ : 'Not available',
                        ),
                        const SizedBox(height: 16),

                        _buildProfileDetailItem(
                          icon: Icons.phone_rounded,
                          label: 'Phone Number',
                          value: phone_.isNotEmpty ? phone_ : 'Not available',
                        ),
                        const SizedBox(height: 32),

                        // Edit Profile Button
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const oldstd_profile_editPage(),
                                ),
                              );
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
                                  Icons.edit_rounded,
                                  size: 20,
                                  color: Colors.white,
                                ),
                                SizedBox(width: 8),
                                Text(
                                  "Edit Profile",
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

  Widget _buildProfileDetailItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE0E0E0),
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
            child: Icon(
              icon,
              size: 18,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 16),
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
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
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

    final urls = Uri.parse('$url/old_std_viewprofile/');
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
            passout_ = data['passout'];
            gender_ = data['gender'];
            phone_ = data['phone'];
            photo_ = data['photo'];
          });
        } else {
          Fluttertoast.showToast(msg: 'Not Found');
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }
}