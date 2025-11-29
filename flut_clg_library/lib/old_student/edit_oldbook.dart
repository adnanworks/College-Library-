// import 'dart:convert';
// import 'dart:io';
// import 'package:flut_college_library/old_student/home.dart';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:fluttertoast/fluttertoast.dart';
//
//
// class oldstd_editbookPage extends StatefulWidget {
//   const oldstd_editbookPage({Key? key}) : super(key: key);
//
//   @override
//   State<oldstd_editbookPage> createState() => _MyEditState();
// }
//
// class _MyEditState extends State<oldstd_editbookPage> {
//   TextEditingController nameController = TextEditingController();
//   TextEditingController priceController = TextEditingController();
//   TextEditingController detailController = TextEditingController();
//   TextEditingController languageController = TextEditingController();
//   TextEditingController establishedyearController = TextEditingController();
//
//   File? _imageFile;
//   String? existingPhotoUrl;
//
//   @override
//   void initState() {
//     super.initState();
//     _loadoldBookDetails();
//   }
//
//   Future<void> _loadoldBookDetails() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String urls = sh.getString('url') ?? '';
//     String img_url = sh.getString('img_url') ?? '';
//     String id = sh.getString('id') ?? '';
//
//     var res = await http.post(
//       Uri.parse('$urls/oldstd_viewbookforedit/'),
//       body: {'id': id},
//     );
//
//     var jsonData = json.decode(res.body);
//     if (jsonData['status'] == 'ok') {
//       setState(() {
//         nameController.text = jsonData['name'];
//         priceController.text = jsonData['price'];
//         detailController.text = jsonData['details'];
//         languageController.text = jsonData['language'];
//         establishedyearController.text = jsonData['establishedyear'];
//         existingPhotoUrl = img_url + jsonData['photo']; // full image URL
//       });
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
//   Future<void> _updateFamilyMember() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String urls = sh.getString('url') ?? '';
//     String id = sh.getString('id') ?? '';
//
//     try {
//       var request = http.MultipartRequest('POST', Uri.parse('$urls/oldstd_editbook/'));
//       request.fields['id'] = id;
//       request.fields['name'] = nameController.text;
//       request.fields['price'] = priceController.text;
//       request.fields['details'] = detailController.text;
//       request.fields['language'] = languageController.text;
//       request.fields['establishedyear'] = establishedyearController.text;
//
//       if (_imageFile != null) {
//         request.files.add(await http.MultipartFile.fromPath('photo', _imageFile!.path));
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
//           MaterialPageRoute(builder: (context) => const oldstd_homePage()),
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
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Edit Book'),
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Center(
//               child: GestureDetector(
//                 onTap: _pickImage,
//                 child: CircleAvatar(
//                   radius: 60,
//                   backgroundColor: Colors.grey[300],
//                   backgroundImage: _imageFile != null
//                       ? FileImage(_imageFile!)
//                       : (existingPhotoUrl != null
//                       ? NetworkImage(existingPhotoUrl!) as ImageProvider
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
//                         size: 18,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20),
//             TextField(
//               controller: nameController,
//               decoration: const InputDecoration(labelText: 'Name'),
//             ),
//             const SizedBox(height: 10),
//             TextField(
//               controller: priceController,
//               decoration: const InputDecoration(labelText: 'Price'),
//               keyboardType: TextInputType.number,
//             ),
//             const SizedBox(height: 10),
//             TextField(
//               controller: detailController,
//               decoration: const InputDecoration(labelText: 'Detail'),
//             ),
//             const SizedBox(height: 10),
//             TextField(
//               controller: languageController,
//               decoration: const InputDecoration(labelText: 'Language'),
//             ),
//             const SizedBox(height: 10),
//             TextField(
//               controller: establishedyearController,
//               decoration: const InputDecoration(labelText: 'Established Year'),
//             ),
//             const SizedBox(height: 25),
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: _updateFamilyMember,
//                 style: ElevatedButton.styleFrom(
//                   padding: const EdgeInsets.symmetric(vertical: 15),
//                   backgroundColor: Colors.blue,
//                 ),
//                 child: const Text(
//                   'Update Book Details',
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
import 'package:flut_college_library/old_student/home.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';

class oldstd_editbookPage extends StatefulWidget {
  const oldstd_editbookPage({Key? key}) : super(key: key);

  @override
  State<oldstd_editbookPage> createState() => _MyEditState();
}

class _MyEditState extends State<oldstd_editbookPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController detailController = TextEditingController();
  TextEditingController languageController = TextEditingController();
  TextEditingController establishedyearController = TextEditingController();

  File? _imageFile;
  String? existingPhotoUrl;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadoldBookDetails();
  }

  Future<void> _loadoldBookDetails() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String urls = sh.getString('url') ?? '';
    String img_url = sh.getString('img_url') ?? '';
    String id = sh.getString('id') ?? '';

    var res = await http.post(
      Uri.parse('$urls/oldstd_viewbookforedit/'),
      body: {'id': id},
    );

    var jsonData = json.decode(res.body);
    if (jsonData['status'] == 'ok') {
      setState(() {
        nameController.text = jsonData['name'];
        priceController.text = jsonData['price'];
        detailController.text = jsonData['details'];
        languageController.text = jsonData['language'];
        establishedyearController.text = jsonData['establishedyear'];
        existingPhotoUrl = img_url + jsonData['photo'];
      });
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

  Future<void> _updateFamilyMember() async {
    if (!_formKey.currentState!.validate()) {
      Fluttertoast.showToast(msg: "Please fix errors in the form");
      return;
    }

    setState(() {
      _isLoading = true;
    });

    SharedPreferences sh = await SharedPreferences.getInstance();
    String urls = sh.getString('url') ?? '';
    String id = sh.getString('id') ?? '';

    try {
      var request = http.MultipartRequest('POST', Uri.parse('$urls/oldstd_editbook/'));
      request.fields['id'] = id;
      request.fields['name'] = nameController.text;
      request.fields['price'] = priceController.text;
      request.fields['details'] = detailController.text;
      request.fields['language'] = languageController.text;
      request.fields['establishedyear'] = establishedyearController.text;

      if (_imageFile != null) {
        request.files.add(await http.MultipartFile.fromPath('photo', _imageFile!.path));
      }

      var response = await request.send();
      var res = await http.Response.fromStream(response);
      var jsonData = json.decode(res.body);

      if (jsonData['status'] == 'ok') {
        Fluttertoast.showToast(msg: jsonData['message']);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const oldstd_homePage()),
        );
      } else {
        Fluttertoast.showToast(msg: 'Update failed. Try again.');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: 'Error: $e');
      print('Update error: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                          Navigator.pop(context);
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
                      const Expanded(
                        child: Text(
                          'Edit Book Details',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // Form Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Material(
                borderRadius: BorderRadius.circular(24),
                elevation: 2,
                color: Colors.white,
                child: Form(
                  key: _formKey,
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        // Book Cover Image
                        GestureDetector(
                          onTap: _pickImage,
                          child: Stack(
                            children: [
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
                                  child: _imageFile != null
                                      ? Image.file(_imageFile!, fit: BoxFit.cover)
                                      : existingPhotoUrl != null
                                      ? Image.network(
                                    existingPhotoUrl!,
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
                                            Icons.book_rounded,
                                            size: 40,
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
                                      Icons.book_rounded,
                                      size: 40,
                                      color: Color(0xFF26A69A),
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF26A69A),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.camera_alt_rounded,
                                    size: 18,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextButton.icon(
                          onPressed: _pickImage,
                          icon: const Icon(Icons.camera_alt_rounded, size: 16),
                          label: const Text(
                            "Change Book Cover",
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Book Name Field
                        _buildFormField(
                          controller: nameController,
                          label: 'Book Name',
                          icon: Icons.title_rounded,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Book name is required';
                            }
                            if (value.trim().length < 2) {
                              return 'Book name must be at least 2 characters';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // Price Field
                        _buildFormField(
                          controller: priceController,
                          label: 'Price (₹)',
                          icon: Icons.attach_money_rounded,
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Price is required';
                            }
                            final price = double.tryParse(value);
                            if (price == null) {
                              return 'Please enter a valid price';
                            }
                            if (price <= 0) {
                              return 'Price must be greater than 0';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // Details Field
                        _buildFormField(
                          controller: detailController,
                          label: 'Book Description',
                          icon: Icons.description_rounded,
                          maxLines: 3,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Book description is required';
                            }
                            if (value.trim().length < 10) {
                              return 'Please provide more detailed description';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // Language Field
                        _buildFormField(
                          controller: languageController,
                          label: 'Language',
                          icon: Icons.language_rounded,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Language is required';
                            }
                            if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
                              return 'Language should contain only letters';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // Published Year Field
                        _buildFormField(
                          controller: establishedyearController,
                          label: 'Published Year',
                          icon: Icons.calendar_today_rounded,
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Published year is required';
                            }
                            if (value.trim().length != 4) {
                              return 'Year must be exactly 4 digits';
                            }
                            final year = int.tryParse(value);
                            if (year == null) {
                              return 'Please enter a valid year';
                            }
                            if (year > 2050) {
                              return 'Year cannot be greater than 2050';
                            }
                            if (year < 1600) {
                              return 'Year cannot be less than 1600';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 32),

                        // Update Button
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: _isLoading ? null : _updateFamilyMember,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF26A69A),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              elevation: 0,
                            ),
                            child: _isLoading
                                ? const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                  ),
                                ),
                                SizedBox(width: 12),
                                Text(
                                  "Updating...",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            )
                                : const Text(
                              "Update Book Details",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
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
    );
  }

  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE0E0E0),
          width: 1,
        ),
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Container(
            padding: const EdgeInsets.all(12),
            child: Icon(
              icon,
              color: const Color(0xFF26A69A),
              size: 20,
            ),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
    );
  }
}