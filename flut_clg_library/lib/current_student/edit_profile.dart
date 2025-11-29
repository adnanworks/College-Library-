// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:fluttertoast/fluttertoast.dart';
// import 'home.dart';
//
// enum Gender { male, female }
//
// class cstd_profile_editPage extends StatefulWidget {
//   const cstd_profile_editPage({Key? key}) : super(key: key);
//
//   @override
//   State<cstd_profile_editPage> createState() => _MyEditState();
// }
//
// class _MyEditState extends State<cstd_profile_editPage> {
//   TextEditingController nameController = TextEditingController();
//   TextEditingController emailController = TextEditingController();
//   TextEditingController departmentController = TextEditingController();
//   TextEditingController registernumberController = TextEditingController();
//   TextEditingController semesterController = TextEditingController();
//   TextEditingController phoneController = TextEditingController();
//   Gender? selectedGender;
//
//   File? _imageFile;
//   String photo_ = "";
//   String img_url_ = "";
//
//   @override
//   void initState() {
//     super.initState();
//     _loadProfileDetails();
//   }
//
//
//   String _buildImageUrl() {
//     if (photo_.isEmpty) return '';
//     if (photo_.startsWith('http')) return photo_;
//     if (img_url_.endsWith('/') && photo_.startsWith('/')) {
//       return "${img_url_}${photo_.substring(1)}";
//     } else if (!img_url_.endsWith('/') && !photo_.startsWith('/')) {
//       return "$img_url_/$photo_";
//     } else {
//       return "$img_url_$photo_";
//     }
//   }
//
//   Future<void> _pickImage() async {
//     final picker = ImagePicker();
//     final picked = await picker.pickImage(source: ImageSource.gallery);
//     if (picked != null) {
//       setState(() {
//         _imageFile = File(picked.path);
//       });
//     }
//   }
//
//   Future<void> _loadProfileDetails() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String urls = sh.getString('url') ?? '';
//     String lid = sh.getString('lid') ?? '';
//     String img_url = sh.getString('img_url') ?? '';
//
//     setState(() {
//       img_url_ = img_url;
//     });
//
//     var res = await http.post(
//       Uri.parse('$urls/cstd_profileviewforedit/'),
//       body: {'lid': lid},
//     );
//
//     var jsonData = json.decode(res.body);
//     if (jsonData['status'] == 'ok') {
//       setState(() {
//         nameController.text = jsonData['name'];
//         departmentController.text = jsonData['department'];
//         registernumberController.text = jsonData['registernumber'];
//         semesterController.text = jsonData['semester'];
//         emailController.text = jsonData['email'];
//         phoneController.text = jsonData['phone'];
//         photo_ = jsonData['photo'] ?? '';
//
//         String gender = jsonData['gender'].toString().toLowerCase();
//         if (gender == 'male') {
//           selectedGender = Gender.male;
//         } else if (gender == 'female') {
//           selectedGender = Gender.female;
//         }
//       });
//     } else {
//       Fluttertoast.showToast(msg: 'Failed to load profile.');
//     }
//   }
//
//   Future<void> _updateProfile() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String urls = sh.getString('url') ?? '';
//     String lid = sh.getString('lid') ?? '';
//
//     try {
//       var request =
//       http.MultipartRequest('POST', Uri.parse('$urls/cstd_editprofile/'));
//       request.fields['lid'] = lid;
//       request.fields['name'] = nameController.text;
//       request.fields['department'] = departmentController.text;
//       request.fields['gender'] =
//       selectedGender == Gender.male ? 'male' : 'female';
//       request.fields['registernumber'] = registernumberController.text;
//       request.fields['semester'] = semesterController.text;
//       request.fields['email'] = emailController.text;
//       request.fields['phone'] = phoneController.text;
//
//       // ✅ Attach image if changed
//       if (_imageFile != null) {
//         request.files
//             .add(await http.MultipartFile.fromPath('photo', _imageFile!.path));
//       }
//
//       var response = await request.send();
//       var res = await http.Response.fromStream(response);
//       var jsonData = json.decode(res.body);
//
//       if (jsonData['status'] == 'ok') {
//         Fluttertoast.showToast(msg: jsonData['message']);
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const Cstd_homePage()),
//         );
//       } else {
//         Fluttertoast.showToast(msg: 'Update failed. Try again.');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: 'Error: $e');
//       print('Update error: $e');
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     String finalImageUrl = _buildImageUrl();
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Edit Profile'),
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//
//             Center(
//               child: GestureDetector(
//                 onTap: _pickImage,
//                 child: CircleAvatar(
//                   radius: 70,
//                   backgroundColor: Colors.grey[300],
//                   backgroundImage: _imageFile != null
//                       ? FileImage(_imageFile!)
//                       : (finalImageUrl.isNotEmpty
//                       ? NetworkImage(finalImageUrl) as ImageProvider
//                       : const AssetImage('assets/person.png')),
//                   child: Align(
//                     alignment: Alignment.bottomRight,
//                     child: Container(
//                       decoration: const BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.blue,
//                       ),
//                       padding: const EdgeInsets.all(5),
//                       child: const Icon(
//                         Icons.edit,
//                         color: Colors.white,
//                         size: 20,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 20),
//             TextField(
//               controller: nameController,
//               decoration: const InputDecoration(labelText: 'Name'),
//             ),
//             const SizedBox(height: 10),
//             TextField(
//               controller: departmentController,
//               decoration: const InputDecoration(labelText: 'Department'),
//             ),
//             const SizedBox(height: 10),
//             const Text(
//               "Gender",
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             Column(
//               children: [
//                 RadioListTile<Gender>(
//                   title: const Text('Male'),
//                   value: Gender.male,
//                   groupValue: selectedGender,
//                   onChanged: (Gender? value) {
//                     setState(() {
//                       selectedGender = value;
//                     });
//                   },
//                 ),
//                 RadioListTile<Gender>(
//                   title: const Text('Female'),
//                   value: Gender.female,
//                   groupValue: selectedGender,
//                   onChanged: (Gender? value) {
//                     setState(() {
//                       selectedGender = value;
//                     });
//                   },
//                 ),
//               ],
//             ),
//             TextField(
//               controller: registernumberController,
//               decoration: const InputDecoration(labelText: 'Reg No'),
//             ),
//             TextField(
//               controller: semesterController,
//               decoration: const InputDecoration(labelText: 'Semester'),
//             ),
//             const SizedBox(height: 10),
//             TextField(
//               controller: emailController,
//               decoration: const InputDecoration(labelText: 'Email'),
//             ),
//             TextField(
//               controller: phoneController,
//               decoration: const InputDecoration(labelText: 'Phone'),
//               keyboardType: TextInputType.number,
//             ),
//             const SizedBox(height: 25),
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: _updateProfile,
//                 style: ElevatedButton.styleFrom(
//                   padding: const EdgeInsets.symmetric(vertical: 15),
//                   backgroundColor: Colors.blue,
//                 ),
//                 child: const Text(
//                   'Save Changes',
//                   style: TextStyle(color: Colors.white, fontSize: 16),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';
import 'home.dart';

enum Gender { male, female }

class cstd_profile_editPage extends StatefulWidget {
  const cstd_profile_editPage({Key? key}) : super(key: key);

  @override
  State<cstd_profile_editPage> createState() => _MyEditState();
}

class _MyEditState extends State<cstd_profile_editPage> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController departmentController = TextEditingController();
  TextEditingController registernumberController = TextEditingController();
  TextEditingController semesterController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  Gender? selectedGender;

  File? _imageFile;
  String photo_ = "";
  String img_url_ = "";

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _loadProfileDetails();
  }

  String _buildImageUrl() {
    if (photo_.isEmpty) return '';
    if (photo_.startsWith('http')) return photo_;
    if (img_url_.endsWith('/') && photo_.startsWith('/')) {
      return "${img_url_}${photo_.substring(1)}";
    } else if (!img_url_.endsWith('/') && !photo_.startsWith('/')) {
      return "$img_url_/$photo_";
    } else {
      return "$img_url_$photo_";
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _imageFile = File(picked.path);
      });
    }
  }

  Future<void> _loadProfileDetails() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String urls = sh.getString('url') ?? '';
    String lid = sh.getString('lid') ?? '';
    String img_url = sh.getString('img_url') ?? '';

    setState(() {
      img_url_ = img_url;
    });

    var res = await http.post(
      Uri.parse('$urls/cstd_profileviewforedit/'),
      body: {'lid': lid},
    );

    var jsonData = json.decode(res.body);
    if (jsonData['status'] == 'ok') {
      setState(() {
        nameController.text = jsonData['name'];
        departmentController.text = jsonData['department'];
        registernumberController.text = jsonData['registernumber'];
        semesterController.text = jsonData['semester'];
        emailController.text = jsonData['email'];
        phoneController.text = jsonData['phone'];
        photo_ = jsonData['photo'] ?? '';

        String gender = jsonData['gender'].toString().toLowerCase();
        if (gender == 'male') {
          selectedGender = Gender.male;
        } else if (gender == 'female') {
          selectedGender = Gender.female;
        }
      });
    } else {
      Fluttertoast.showToast(msg: 'Failed to load profile.');
    }
  }

  Future<void> _updateProfile() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    SharedPreferences sh = await SharedPreferences.getInstance();
    String urls = sh.getString('url') ?? '';
    String lid = sh.getString('lid') ?? '';

    try {
      var request =
      http.MultipartRequest('POST', Uri.parse('$urls/cstd_editprofile/'));
      request.fields['lid'] = lid;
      request.fields['name'] = nameController.text;
      request.fields['department'] = departmentController.text;
      request.fields['gender'] =
      selectedGender == Gender.male ? 'male' : 'female';
      request.fields['registernumber'] = registernumberController.text;
      request.fields['semester'] = semesterController.text;
      request.fields['email'] = emailController.text;
      request.fields['phone'] = phoneController.text;


      if (_imageFile != null) {
        request.files
            .add(await http.MultipartFile.fromPath('photo', _imageFile!.path));
      }

      var response = await request.send();
      var res = await http.Response.fromStream(response);
      var jsonData = json.decode(res.body);

      if (jsonData['status'] == 'ok') {
        Fluttertoast.showToast(msg: jsonData['message']);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Cstd_homePage()),
        );
      } else {
        Fluttertoast.showToast(msg: 'Update failed. Try again.');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: 'Error: $e');
      print('Update error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    String finalImageUrl = _buildImageUrl();

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Edit Profile'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Image Section
              Center(
                child: Stack(
                  children: [
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.blueAccent,
                          width: 3,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: _imageFile != null
                            ? Image.file(_imageFile!, fit: BoxFit.cover)
                            : (finalImageUrl.isNotEmpty
                            ? Image.network(
                          finalImageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Icon(
                                Icons.person,
                                size: 50,
                                color: Colors.grey[400],
                              ),
                        )
                            : Icon(
                          Icons.person,
                          size: 50,
                          color: Colors.grey[400],
                        )),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: GestureDetector(
                        onTap: _pickImage,
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.blueAccent,
                          ),
                          child: const Icon(
                            Icons.camera_alt_rounded,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),


              _buildModernTextField(
                controller: nameController,
                label: 'Full Name',
                icon: Icons.person_rounded,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              _buildModernTextField(
                controller: departmentController,
                label: 'Department',
                icon: Icons.school_rounded,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your department';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // Gender Selection
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.people_rounded, color: Colors.grey[600], size: 20),
                        const SizedBox(width: 12),
                        Text(
                          'Gender',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _buildGenderOption(
                            gender: Gender.male,
                            label: 'Male',
                            isSelected: selectedGender == Gender.male,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildGenderOption(
                            gender: Gender.female,
                            label: 'Female',
                            isSelected: selectedGender == Gender.female,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              _buildModernTextField(
                controller: registernumberController,
                label: 'Register Number',
                icon: Icons.badge_rounded,

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter register number';
                  }
                  if (value.length > 10) {
                    return 'Register number must be max 10 characters';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              _buildModernTextField(
                controller: semesterController,
                label: 'Semester',
                icon: Icons.library_books_rounded,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter semester';
                  }
                  final semester = int.tryParse(value);
                  if (semester == null) {
                    return 'Please enter a valid number';
                  }
                  if (semester >= 10) {
                    return 'Semester must be under 10';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              _buildModernTextField(
                controller: emailController,
                label: 'Email',
                icon: Icons.email_rounded,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter email';
                  }
                  if (!value.contains('@')) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              _buildModernTextField(
                controller: phoneController,
                label: 'Phone',
                icon: Icons.phone_rounded,
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter phone number';
                  }
                  if (!RegExp(r'^[6-9][0-9]{9}$').hasMatch(value)) {
                    return 'Please enter a valid phone number';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 32),

              // Save Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _updateProfile,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shadowColor: Colors.transparent,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Save Changes',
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
    );
  }

  Widget _buildModernTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
            color: Colors.grey[600],
            fontWeight: FontWeight.w500,
          ),
          prefixIcon: Icon(icon, color: Colors.grey[500]),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildGenderOption({
    required Gender gender,
    required String label,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedGender = gender;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blueAccent.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? Colors.blueAccent : Colors.grey[300]!,
            width: 2,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? Colors.blueAccent : Colors.grey[400]!,
                  width: 2,
                ),
                color: isSelected ? Colors.blueAccent : Colors.transparent,
              ),
              child: isSelected
                  ? const Icon(
                Icons.check,
                size: 12,
                color: Colors.white,
              )
                  : null,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.blueAccent : Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
