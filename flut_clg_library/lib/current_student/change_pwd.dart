// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
//
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../login_page.dart';
//
//
//
// void main() {
//   runApp(const cstd_changepwd());
// }
//
// class cstd_changepwd extends StatelessWidget {
//   const cstd_changepwd({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'ChangePassword',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const cstd_changepwdPage(title: 'ChangePassword'),
//     );
//   }
// }
//
// class cstd_changepwdPage extends StatefulWidget {
//   const cstd_changepwdPage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<cstd_changepwdPage> createState() => cstd_changepwdPageState();
// }
//
// class cstd_changepwdPageState extends State<cstd_changepwdPage> {
//   @override
//   Widget build(BuildContext context) {
//     TextEditingController oldpasswordController = new TextEditingController();
//     TextEditingController newpasswordController = new TextEditingController();
//     TextEditingController confirmpasswordController =new TextEditingController();
//
//     return WillPopScope(
//       onWillPop: () async {
//         return true;
//       },
//       child: Scaffold(
//
//         body: SingleChildScrollView(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: <Widget>[
//               Padding(
//                 padding: const EdgeInsets.all(8),
//                 child: TextField(
//                   controller: oldpasswordController,
//                   decoration: InputDecoration(
//                     border: OutlineInputBorder(),
//                     label: Text("Old Password"),
//                   ),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(8),
//                 child: TextField(
//                   controller: newpasswordController,
//                   decoration: InputDecoration(
//                     border: OutlineInputBorder(),
//                     label: Text("New Password"),
//                   ),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(8),
//                 child: TextField(
//                   controller: confirmpasswordController,
//                   decoration: InputDecoration(
//                     border: OutlineInputBorder(),
//                     label: Text("Confirm Password"),
//                   ),
//                 ),
//               ),
//
//               ElevatedButton(
//                 onPressed: () async {
//                   String oldp = oldpasswordController.text.toString();
//                   String newp = newpasswordController.text.toString();
//                   String cnfrmp = confirmpasswordController.text.toString();
//
//                   SharedPreferences sh = await SharedPreferences.getInstance();
//                   String url = sh.getString('url').toString();
//                   String lid = sh.getString('lid').toString();
//                   print(lid);
//
//                   final urls = Uri.parse('$url/cstd_changepassword/');
//                   try {
//                     final response = await http.post(
//                       urls,
//                       body: {
//                         'oldpassword': oldp,
//                         'newpassword': newp,
//                         'confirmpassword': cnfrmp,
//                         'lid': lid,
//                       },
//                     );
//                     if (response.statusCode == 200) {
//                       String status = jsonDecode(response.body)['status'];
//                       if (status == 'ok') {
//                         Fluttertoast.showToast(
//                           msg: 'Password Changed Successfully',
//                         );
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => MyLoginPage(title: 'Login'),
//                           ),
//                         );
//                       } else {
//                         Fluttertoast.showToast(msg: 'Incorrect Password');
//                       }
//                     } else {
//                       Fluttertoast.showToast(msg: 'Network Error');
//                     }
//                   } catch (e) {
//                     Fluttertoast.showToast(msg: e.toString());
//                   }
//                 },
//                 child: Text("ChangePassword"),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//


import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../login_page.dart';

void main() {
  runApp(const cstd_changepwd());
}

class cstd_changepwd extends StatelessWidget {
  const cstd_changepwd({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ChangePassword',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const cstd_changepwdPage(title: 'ChangePassword'),
    );
  }
}

class cstd_changepwdPage extends StatefulWidget {
  const cstd_changepwdPage({super.key, required this.title});

  final String title;

  @override
  State<cstd_changepwdPage> createState() => cstd_changepwdPageState();
}

class cstd_changepwdPageState extends State<cstd_changepwdPage> {
  TextEditingController oldpasswordController = TextEditingController();
  TextEditingController newpasswordController = TextEditingController();
  TextEditingController confirmpasswordController = TextEditingController();

  bool _isOldPasswordVisible = false;
  bool _isNewPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  bool _hasMinLength = false;
  bool _hasUpperCase = false;
  bool _hasSpecialChar = false;

  void _validatePassword(String password) {
    setState(() {
      _hasMinLength = password.length >= 8;
      _hasUpperCase = password.contains(RegExp(r'[A-Z]'));
      _hasSpecialChar = password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
    });
  }

  bool _isPasswordValid() {
    return _hasMinLength && _hasUpperCase && _hasSpecialChar;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return true;
      },
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: <Widget>[
                // Header
                Row(
                  children: [
                    // IconButton(
                    //   onPressed: () => Navigator.of(context).pop(),
                    //   icon: const Icon(Icons.arrow_back_rounded, size: 24),
                    //   color: Colors.grey[700],
                    // ),
                    const SizedBox(width: 16),
                    Text(
                      widget.title,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                // Password Icon
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.deepPurple.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.lock_reset_rounded,
                    size: 40,
                    color: Colors.deepPurple,
                  ),
                ),

                const SizedBox(height: 40),

                // Password Fields
                _buildPasswordField(
                  controller: oldpasswordController,
                  label: "Old Password",
                  isVisible: _isOldPasswordVisible,
                  onVisibilityChanged: () {
                    setState(() {
                      _isOldPasswordVisible = !_isOldPasswordVisible;
                    });
                  },
                ),

                const SizedBox(height: 20),

                _buildPasswordField(
                  controller: newpasswordController,
                  label: "New Password",
                  isVisible: _isNewPasswordVisible,
                  onVisibilityChanged: () {
                    setState(() {
                      _isNewPasswordVisible = !_isNewPasswordVisible;
                    });
                  },
                  onChanged: (value) {
                    _validatePassword(value);
                  },
                ),

                // Password Requirements
                if (newpasswordController.text.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  _buildPasswordRequirements(),
                ],

                const SizedBox(height: 20),

                _buildPasswordField(
                  controller: confirmpasswordController,
                  label: "Confirm Password",
                  isVisible: _isConfirmPasswordVisible,
                  onVisibilityChanged: () {
                    setState(() {
                      _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                    });
                  },
                ),

                const SizedBox(height: 40),


                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      String oldp = oldpasswordController.text.toString();
                      String newp = newpasswordController.text.toString();
                      String cnfrmp = confirmpasswordController.text.toString();

                      // Validation
                      if (oldp.isEmpty || newp.isEmpty || cnfrmp.isEmpty) {
                        Fluttertoast.showToast(
                          msg: 'Please fill all fields',
                          backgroundColor: Colors.redAccent,
                          textColor: Colors.white,
                          gravity: ToastGravity.BOTTOM,
                        );
                        return;
                      }

                      if (!_isPasswordValid()) {
                        Fluttertoast.showToast(
                          msg: 'Password does not meet requirements',
                          backgroundColor: Colors.redAccent,
                          textColor: Colors.white,
                          gravity: ToastGravity.BOTTOM,
                        );
                        return;
                      }

                      if (newp != cnfrmp) {
                        Fluttertoast.showToast(
                          msg: 'Passwords do not match',
                          backgroundColor: Colors.redAccent,
                          textColor: Colors.white,
                          gravity: ToastGravity.BOTTOM,
                        );
                        return;
                      }

                      SharedPreferences sh = await SharedPreferences.getInstance();
                      String url = sh.getString('url').toString();
                      String lid = sh.getString('lid').toString();
                      print(lid);

                      final urls = Uri.parse('$url/cstd_changepassword/');
                      try {
                        final response = await http.post(
                          urls,
                          body: {
                            'oldpassword': oldp,
                            'newpassword': newp,
                            'confirmpassword': cnfrmp,
                            'lid': lid,
                          },
                        );
                        if (response.statusCode == 200) {
                          String status = jsonDecode(response.body)['status'];
                          if (status == 'ok') {
                            Fluttertoast.showToast(
                              msg: 'Password Changed Successfully',
                              backgroundColor: Colors.green,
                              textColor: Colors.white,
                              gravity: ToastGravity.BOTTOM,
                            );
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => MyLoginPage(title: 'Login'),
                              ),
                            );
                          } else {
                            Fluttertoast.showToast(
                              msg: 'Incorrect Password',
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
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "ChangePassword",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String label,
    required bool isVisible,
    required VoidCallback onVisibilityChanged,
    ValueChanged<String>? onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        obscureText: !isVisible,
        onChanged: onChanged,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
            color: Colors.grey[600],
            fontWeight: FontWeight.w500,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          suffixIcon: IconButton(
            onPressed: onVisibilityChanged,
            icon: Icon(
              isVisible ? Icons.visibility_rounded : Icons.visibility_off_rounded,
              color: Colors.grey[500],
            ),
          ),
        ),
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildPasswordRequirements() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Password Requirements:',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          _buildRequirementItem('At least 8 characters', _hasMinLength),
          _buildRequirementItem('1 uppercase letter (A-Z)', _hasUpperCase),
          _buildRequirementItem('1 special character (!@#\$% etc.)', _hasSpecialChar),
        ],
      ),
    );
  }

  Widget _buildRequirementItem(String text, bool isMet) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: isMet ? Colors.green : Colors.transparent,
              border: Border.all(
                color: isMet ? Colors.green : Colors.grey[400]!,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: isMet
                ? const Icon(
              Icons.check,
              size: 14,
              color: Colors.white,
            )
                : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 13,
                color: isMet ? Colors.green : Colors.grey[600],
                fontWeight: isMet ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}