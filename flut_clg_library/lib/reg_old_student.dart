// import 'dart:convert';
// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:image_picker/image_picker.dart';
//
// import 'login_page.dart';
// enum Gender { male, female }
//
//
//
// class AppColors {
//   static const Color primaryBlue = Color(0xFF1453AE);
//   static const Color accentGreen = Color(0xFF34D399);
//   static const Color backgroundLight = Color(0xFFF7F7F7);
// }
//
// class reg_oldStd extends StatefulWidget {
//   const reg_oldStd({super.key});
//
//   @override
//   State<reg_oldStd> createState() => reg_oldStdState();
// }
//
// class reg_oldStdState extends State<reg_oldStd> {
//   final _formKey = GlobalKey<FormState>();
//
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _departmentController = TextEditingController();
//   final TextEditingController _regnumberController = TextEditingController();
//   final TextEditingController _passoutController = TextEditingController();
//   final TextEditingController _phoneController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final TextEditingController _cpasswordController = TextEditingController();
//
//   Gender? selectedGender;
//   File? _selectedImage;
//
//
//
//   Future<void> _chooseImage() async {
//     try {
//       final ImagePicker picker = ImagePicker();
//       final XFile? pickedFile = await picker.pickImage(
//         source: ImageSource.gallery,
//         maxWidth: 800,
//         maxHeight: 800,
//         imageQuality: 80,
//       );
//
//       if (pickedFile != null) {
//         setState(() {
//           _selectedImage = File(pickedFile.path);
//         });
//       } else {
//         Fluttertoast.showToast(msg: "No image selected");
//       }
//     } catch (e) {
//       print("Image picker error: $e");
//       Fluttertoast.showToast(msg: "Failed to pick image: $e");
//     }
//   }
//
//   Future<void> _sendData() async {
//     if (_formKey.currentState!.validate()) {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String? url = sh.getString('url');
//
//       if (url == null) {
//         Fluttertoast.showToast(msg: "Server URL not found.");
//         return;
//       }
//       if (selectedGender == null) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Please select gender')),
//         );
//         return;
//       }
//
//       final uri = Uri.parse('$url/old_std_register/');
//       var request = http.MultipartRequest('POST', uri);
//
//       request.fields['name'] = _nameController.text;
//       request.fields['email'] = _emailController.text;
//       request.fields['department'] = _departmentController.text;
//       request.fields['gender'] = selectedGender == Gender.male ? 'male' : 'female';
//       request.fields['regnumber'] = _regnumberController.text;
//       request.fields['passout'] = _passoutController.text;
//       request.fields['phone'] = _phoneController.text;
//
//       request.fields['password'] = _passwordController.text;
//       request.fields['cpassword'] = _cpasswordController.text;
//
//       if (_selectedImage != null) {
//         if (await _selectedImage!.exists()) {
//           request.files.add(
//             await http.MultipartFile.fromPath(
//               'photo',
//               _selectedImage!.path,
//               filename: 'old_student_${DateTime.now().millisecondsSinceEpoch}.jpg',
//             ),
//           );
//         } else {
//           Fluttertoast.showToast(msg: "Selected image file not found");
//         }
//       }
//
//
//       try {
//         var response = await request.send();
//         var respStr = await response.stream.bytesToString();
//         var data = jsonDecode(respStr);
//
//         if (response.statusCode == 200 && data['status'] == 'ok') {
//           Fluttertoast.showToast(msg: data['message']);
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(builder: (context) => const MyLoginPage(title: '')),
//           );
//         } else {
//           Fluttertoast.showToast(msg: data['message'] ?? "Unexpected response");
//         }
//
//
//       } catch (e) {
//         Fluttertoast.showToast(msg: "Network Error: $e");
//       }
//     } else {
//       Fluttertoast.showToast(msg: "Please fix errors in the form");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     const OutlineInputBorder focusedBorder = OutlineInputBorder(
//       borderRadius: BorderRadius.all(Radius.circular(10.0)),
//       borderSide: BorderSide(color: AppColors.accentGreen, width: 2.5),
//     );
//
//     const OutlineInputBorder defaultBorder = OutlineInputBorder(
//       borderRadius: BorderRadius.all(Radius.circular(10.0)),
//       borderSide: BorderSide(color: AppColors.primaryBlue, width: 1.5),
//     );
//
//     InputDecoration _buildInputDecoration(String label) {
//       return InputDecoration(
//         labelText: label,
//         labelStyle: const TextStyle(color: AppColors.primaryBlue),
//         border: defaultBorder,
//         enabledBorder: defaultBorder,
//         focusedBorder: focusedBorder,
//         filled: true,
//         fillColor: Colors.white,
//         contentPadding:
//         const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       );
//     }
//
//     return WillPopScope(
//       onWillPop: () async {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const MyLoginPage(title: '')),
//         );
//         return false;
//       },
//       child: Scaffold(
//         backgroundColor: AppColors.backgroundLight,
//         appBar: AppBar(
//           title: const Text('New User Registration'),
//           centerTitle: true,
//           backgroundColor: AppColors.primaryBlue,
//           foregroundColor: Colors.white,
//           elevation: 5,
//         ),
//         body: SingleChildScrollView(
//           padding: const EdgeInsets.all(20),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 ElevatedButton(
//                   onPressed: _chooseImage,
//                   child: const Text("Add Photo"),
//                 ),
//                 if (_selectedImage != null)
//                   Image.file(
//                     _selectedImage!,
//                     width: 100,
//                     height: 100,
//                     fit: BoxFit.cover,
//                   ),
//
//
//                 TextFormField(
//                   controller: _nameController,
//                   decoration: _buildInputDecoration('Full Name'),
//                   validator: (value) => value == null || value.trim().isEmpty
//                       ? 'Name is required'
//                       : null,
//                 ),
//                 const SizedBox(height: 15),
//                 TextFormField(
//                   controller: _departmentController,
//                   decoration: _buildInputDecoration('Department'),
//                   validator: (value) => value == null || value.trim().isEmpty
//                       ? 'Department is required'
//                       : null,
//                 ),
//                 const SizedBox(height: 15),
//                 const SizedBox(height: 10),
//                 const Text(
//                   "Gender",
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: AppColors.primaryBlue,
//                   ),
//                 ),
//                 Column(
//                   children: [
//                     RadioListTile<Gender>(
//                       title: const Text('Male'),
//                       value: Gender.male,
//                       groupValue: selectedGender,
//                       activeColor: AppColors.primaryBlue,
//                       onChanged: (Gender? value) {
//                         setState(() {
//                           selectedGender = value;
//                         });
//                       },
//                     ),
//                     RadioListTile<Gender>(
//                       title: const Text('Female'),
//                       value: Gender.female,
//                       groupValue: selectedGender,
//                       activeColor: AppColors.primaryBlue,
//                       onChanged: (Gender? value) {
//                         setState(() {
//                           selectedGender = value;
//                         });
//                       },
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 15),
//                 TextFormField(
//                   controller: _regnumberController,
//                   decoration: _buildInputDecoration('Reg no'),
//                   validator: (value) => value == null || value.trim().isEmpty
//                       ? 'Reg no is required'
//                       : null,
//                 ),
//                 const SizedBox(height: 15),
//
//                 TextFormField(
//                   controller: _passoutController,
//                   decoration: _buildInputDecoration('Passout year'),
//                   keyboardType: TextInputType.phone,
//                   validator: (value) => value == null || value.trim().isEmpty
//                       ? 'Passout year is required'
//                       : null,
//                 ),
//                 const SizedBox(height: 15),
//
//                 TextFormField(
//                   controller: _phoneController,
//                   decoration: _buildInputDecoration('Phone Number'),
//                   keyboardType: TextInputType.phone,
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'Phone number is required';
//                     }
//                     if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
//                       return 'Enter a valid 10-digit phone number';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 15),
//
//                 TextFormField(
//                   controller: _emailController,
//                   decoration: _buildInputDecoration('Email'),
//                   keyboardType: TextInputType.emailAddress,
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'Email is required';
//                     }
//                     if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
//                       return 'Enter a valid email';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 15),
//
//                 TextFormField(
//                   controller: _passwordController,
//                   obscureText: true,
//                   decoration: _buildInputDecoration('Password'),
//                   validator: (value) => value == null || value.trim().isEmpty
//                       ? 'Password is required'
//                       : null,
//                 ),
//                 const SizedBox(height: 30),
//                 TextFormField(
//                   controller: _cpasswordController,
//                   obscureText: true,
//                   decoration: _buildInputDecoration('Password'),
//                   validator: (value) => value == null || value.trim().isEmpty
//                       ? 'Password is required'
//                       : null,
//                 ),
//                 SizedBox(height: 20,),
//
//                 ElevatedButton(
//                   onPressed: _sendData,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppColors.accentGreen,
//                     foregroundColor: Colors.white,
//                     padding: const EdgeInsets.symmetric(vertical: 15),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     textStyle: const TextStyle(
//                         fontSize: 18, fontWeight: FontWeight.bold),
//                     elevation: 5,
//                     minimumSize: const Size.fromHeight(50),
//                   ),
//                   child: const Text("Register Account"),
//                 ),
//                 const SizedBox(height: 20),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';

import 'login_page.dart';

enum Gender { male, female }

// --- Enhanced Color Palette ---
class AppColors {
  static const Color primaryBlue = Color(0xFF1453AE);
  static const Color accentGreen = Color(0xFF34D399);
  static const Color backgroundLight = Color(0xFFF7F7F7);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF666666);
  static const Color borderLight = Color(0xFFE0E0E0);
}

class reg_oldStd extends StatefulWidget {
  const reg_oldStd({super.key});

  @override
  State<reg_oldStd> createState() => reg_oldStdState();
}

class reg_oldStdState extends State<reg_oldStd> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _departmentController = TextEditingController();
  final TextEditingController _regnumberController = TextEditingController();
  final TextEditingController _passoutController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _cpasswordController = TextEditingController();

  Gender? selectedGender;
  File? _selectedImage;

  // Network background image URL
  final String backgroundImageUrl = 'https://images.pexels.com/photos/1907785/pexels-photo-1907785.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500';

  Future<void> _chooseImage() async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? pickedFile = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 80,
      );

      if (pickedFile != null) {
        setState(() {
          _selectedImage = File(pickedFile.path);
        });
      } else {
        Fluttertoast.showToast(msg: "No image selected");
      }
    } catch (e) {
      print("Image picker error: $e");
      Fluttertoast.showToast(msg: "Failed to pick image: $e");
    }
  }

  Future<void> _sendData() async {
    if (_formKey.currentState!.validate()) {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String? url = sh.getString('url');

      if (url == null) {
        Fluttertoast.showToast(msg: "Server URL not found.");
        return;
      }
      if (selectedGender == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select gender')),
        );
        return;
      }

      final uri = Uri.parse('$url/old_std_register/');
      var request = http.MultipartRequest('POST', uri);

      request.fields['name'] = _nameController.text;
      request.fields['email'] = _emailController.text;
      request.fields['department'] = _departmentController.text;
      request.fields['gender'] = selectedGender == Gender.male ? 'male' : 'female';
      request.fields['regnumber'] = _regnumberController.text;
      request.fields['passout'] = _passoutController.text;
      request.fields['phone'] = _phoneController.text;
      request.fields['password'] = _passwordController.text;
      request.fields['cpassword'] = _cpasswordController.text;

      if (_selectedImage != null) {
        if (await _selectedImage!.exists()) {
          request.files.add(
            await http.MultipartFile.fromPath(
              'photo',
              _selectedImage!.path,
              filename: 'old_student_${DateTime.now().millisecondsSinceEpoch}.jpg',
            ),
          );
        } else {
          Fluttertoast.showToast(msg: "Selected image file not found");
        }
      }

      try {
        var response = await request.send();
        var respStr = await response.stream.bytesToString();
        var data = jsonDecode(respStr);

        if (response.statusCode == 200 && data['status'] == 'ok') {
          Fluttertoast.showToast(msg: data['message']);
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const MyLoginPage(title: '')),
          );
        } else {
          Fluttertoast.showToast(msg: data['message'] ?? "Unexpected response");
        }
      } catch (e) {
        Fluttertoast.showToast(msg: "Network Error: $e");
      }
    } else {
      Fluttertoast.showToast(msg: "Please fix errors in the form");
    }
  }

  @override
  Widget build(BuildContext context) {
    const OutlineInputBorder focusedBorder = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(12.0)),
      borderSide: BorderSide(color: AppColors.accentGreen, width: 2.0),
    );

    const OutlineInputBorder defaultBorder = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(12.0)),
      borderSide: BorderSide(color: AppColors.borderLight, width: 1.0),
    );

    InputDecoration _buildInputDecoration(String label, {Widget? suffixIcon}) {
      return InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(
          color: AppColors.textSecondary,
          fontWeight: FontWeight.w500,
        ),
        floatingLabelStyle: const TextStyle(color: AppColors.primaryBlue),
        border: defaultBorder,
        enabledBorder: defaultBorder,
        focusedBorder: focusedBorder,
        filled: true,
        fillColor: AppColors.surfaceWhite,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        suffixIcon: suffixIcon,
      );
    }

    return WillPopScope(
      onWillPop: () async {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const MyLoginPage(title: '')),
        );
        return false;
      },
      child: Scaffold(
        backgroundColor: AppColors.backgroundLight,
        appBar: AppBar(
          title: const Text(
            'Registration Form',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 18,
            ),
          ),
          centerTitle: true,
          backgroundColor: AppColors.surfaceWhite,
          foregroundColor: AppColors.textPrimary,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_rounded),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const MyLoginPage(title: '')),
              );
            },
          ),
        ),
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(backgroundImageUrl),
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                Colors.black.withOpacity(0.03),
                BlendMode.darken,
              ),
            ),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Profile Image Section
                  Container(
                    alignment: Alignment.center,
                    margin: const EdgeInsets.only(bottom: 32),
                    child: Stack(
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.surfaceWhite,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                            border: Border.all(
                              color: AppColors.primaryBlue,
                              width: 2,
                            ),
                          ),
                          child: _selectedImage != null
                              ? ClipOval(
                            child: Image.file(
                              _selectedImage!,
                              width: 96,
                              height: 96,
                              fit: BoxFit.cover,
                            ),
                          )
                              : Icon(
                            Icons.school_rounded,
                            size: 40,
                            color: AppColors.textSecondary.withOpacity(0.5),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: GestureDetector(
                            onTap: _chooseImage,
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: AppColors.primaryBlue,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.surfaceWhite,
                                  width: 2,
                                ),
                              ),
                              child: const Icon(
                                Icons.camera_alt_rounded,
                                size: 16,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Form Container
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceWhite,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 16,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Old Student Registration',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Join our Community and stay connected',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Name Field
                        TextFormField(
                          controller: _nameController,
                          decoration: _buildInputDecoration('Full Name'),
                          validator: (value) =>
                          value == null || value.trim().isEmpty ? 'Name is required' : null,
                        ),
                        const SizedBox(height: 16),

                        // Department Field
                        TextFormField(
                          controller: _departmentController,
                          decoration: _buildInputDecoration('Department'),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Department is required';
                            }
                            if (RegExp(r'[0-9]').hasMatch(value)) {
                              return 'Department name cannot contain numbers';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // Gender Selection
                        const Text(
                          "Gender",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () {
                                  setState(() {
                                    selectedGender = Gender.male;
                                  });
                                },
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: selectedGender == Gender.male
                                      ? AppColors.primaryBlue.withOpacity(0.1)
                                      : Colors.transparent,
                                  foregroundColor: selectedGender == Gender.male
                                      ? AppColors.primaryBlue
                                      : AppColors.textSecondary,
                                  side: BorderSide(
                                    color: selectedGender == Gender.male
                                        ? AppColors.primaryBlue
                                        : AppColors.borderLight,
                                    width: selectedGender == Gender.male ? 2 : 1,
                                  ),
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: const Text('Male'),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () {
                                  setState(() {
                                    selectedGender = Gender.female;
                                  });
                                },
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: selectedGender == Gender.female
                                      ? AppColors.primaryBlue.withOpacity(0.1)
                                      : Colors.transparent,
                                  foregroundColor: selectedGender == Gender.female
                                      ? AppColors.primaryBlue
                                      : AppColors.textSecondary,
                                  side: BorderSide(
                                    color: selectedGender == Gender.female
                                        ? AppColors.primaryBlue
                                        : AppColors.borderLight,
                                    width: selectedGender == Gender.female ? 2 : 1,
                                  ),
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: const Text('Female'),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Registration Number
                        TextFormField(
                          controller: _regnumberController,
                          decoration: _buildInputDecoration('Registration Number'),
                          inputFormatters: [
                            TextInputFormatter.withFunction((oldValue, newValue) {
                              return newValue.copyWith(
                                text: newValue.text.toUpperCase(),
                                selection: newValue.selection,
                              );
                            }),
                          ],
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Registration number is required';
                            }
                            if (value.length > 10) {
                              return 'Registration number must be at most 10 characters';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // Passout Year
                        TextFormField(
                          controller: _passoutController,
                          decoration: _buildInputDecoration('Passout Year'),
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Passout year is required';
                            }
                            final year = int.tryParse(value);
                            if (year == null || year < 1900 || year > DateTime.now().year) {
                              return 'Enter a valid passout year';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // Phone Number
                        TextFormField(
                          controller: _phoneController,
                          decoration: _buildInputDecoration('Phone Number'),
                          keyboardType: TextInputType.phone,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Phone number is required';
                            }
                            if (!RegExp(r'^[6-9][0-9]{9}$').hasMatch(value)) {
                              return 'Enter valid phone number starting with 6,7,8,9';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // Email
                        TextFormField(
                          controller: _emailController,
                          decoration: _buildInputDecoration('Email Address'),
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Email is required';
                            }
                            if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
                              return 'Enter a valid email address';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // Password
                        TextFormField(
                          controller: _passwordController,
                          obscureText: true,
                          decoration: _buildInputDecoration(
                            'Password',
                            suffixIcon: Icon(
                              Icons.lock_outline_rounded,
                              color: AppColors.textSecondary.withOpacity(0.5),
                              size: 20,
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Password is required';
                            }
                            if (!RegExp(r'^(?=.*[A-Z])(?=.*[!@#\$%^&*]).{8,}$').hasMatch(value)) {
                              return 'Password must have 1 capital, 1 special char, 8+ chars';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // Confirm Password
                        TextFormField(
                          controller: _cpasswordController,
                          obscureText: true,
                          decoration: _buildInputDecoration(
                            'Confirm Password',
                            suffixIcon: Icon(
                              Icons.lock_outline_rounded,
                              color: AppColors.textSecondary.withOpacity(0.5),
                              size: 20,
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Confirm Password is required';
                            }
                            if (value != _passwordController.text) {
                              return 'Passwords do not match';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 24),

                        // Register Button
                        ElevatedButton(
                          onPressed: _sendData,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryBlue,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                            elevation: 0,
                            minimumSize: const Size.fromHeight(50),
                          ),
                          child: const Text("Register"),
                        ),
                        const SizedBox(height: 16),

                        // Terms Notice
                        const Text(
                          'By registering, you agree to our  terms and privacy policy',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
