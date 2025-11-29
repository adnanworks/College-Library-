//
// import 'dart:convert';
// import 'dart:io';
//
// import 'package:flut_college_library/old_student/view_addedbooks.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:image_picker/image_picker.dart';
//
// import 'home.dart';
//
// void main() {
//   runApp(oldstd_addbook());
// }
//
// class oldstd_addbook extends StatelessWidget {
//   const oldstd_addbook({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Add Book ',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       home: oldstd_addbookPage(title: 'Add Book'),
//     );
//   }
// }
//
// class oldstd_addbookPage extends StatefulWidget {
//   const oldstd_addbookPage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<oldstd_addbookPage> createState() => oldstd_addbookPageState();
// }
//
// class oldstd_addbookPageState extends State<oldstd_addbookPage> {
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   final TextEditingController _nametextController = TextEditingController();
//   final TextEditingController _pricetextController = TextEditingController();
//   final TextEditingController _detailstextController = TextEditingController();
//   final TextEditingController _languagetextController = TextEditingController();
//   final TextEditingController _establishedyearController = TextEditingController();
//   File? _selectedImage;
//   bool _isLoading = false;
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
//     if (!_formKey.currentState!.validate()) {
//       Fluttertoast.showToast(msg: "Please fix errors in the form");
//       return;
//     }
//
//     setState(() {
//       _isLoading = true;
//     });
//
//     try {
//       String name = _nametextController.text.trim();
//       String price = _pricetextController.text.trim();
//       String details = _detailstextController.text.trim();
//       String language = _languagetextController.text.trim();
//       String establishedyear = _establishedyearController.text.trim();
//
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String? url = sh.getString('url');
//       String lid = sh.getString('lid') ?? '';
//
//       if (url == null) {
//         Fluttertoast.showToast(msg: "Server URL not found.");
//         return;
//       }
//
//       final uri = Uri.parse('$url/oldstd_addBook/');
//       var request = http.MultipartRequest('POST', uri);
//
//       request.fields['name'] = name;
//       request.fields['price'] = price;
//       request.fields['details'] = details;
//       request.fields['language'] = language;
//       request.fields['establishedyear'] = establishedyear;
//       request.fields['lid'] = lid;
//
//
//       if (_selectedImage != null) {
//         if (await _selectedImage!.exists()) {
//           request.files.add(
//             await http.MultipartFile.fromPath(
//               'photo',
//               _selectedImage!.path,
//               filename: 'old_book_${DateTime.now().millisecondsSinceEpoch}.jpg',
//             ),
//           );
//         } else {
//           Fluttertoast.showToast(msg: "Selected image file not found");
//         }
//       }
//
//       var response = await request.send();
//       var respStr = await response.stream.bytesToString();
//       var data = jsonDecode(respStr);
//
//       if (response.statusCode == 200) {
//         if (data['status'] == 'ok') {
//           Fluttertoast.showToast(msg: "Submitted successfully.");
//           _clearForm();
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(builder: (context) => const oldstd_homePage()),
//           );
//         } else {
//           Fluttertoast.showToast(msg: "Submission failed: ${data['message'] ?? 'Unknown error'}");
//         }
//       } else {
//         Fluttertoast.showToast(msg: "Server error: ${response.statusCode}");
//       }
//     } catch (e) {
//       print("Error sending data: $e");
//       Fluttertoast.showToast(msg: "Error: ${e.toString()}");
//     } finally {
//       setState(() {
//         _isLoading = false;
//       });
//     }
//   }
//
//   void _clearForm() {
//     _nametextController.clear();
//     _pricetextController.clear();
//     _detailstextController.clear();
//     _languagetextController.clear();
//     _establishedyearController.clear();
//     setState(() {
//       _selectedImage = null;
//     });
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
//         resizeToAvoidBottomInset: true,
//         appBar: AppBar(
//           title: Text(widget.title),
//           centerTitle: true,
//           backgroundColor: Theme.of(context).colorScheme.primary,
//           foregroundColor: Colors.white,
//         ),
//         body: SafeArea(
//           child: _isLoading
//               ? const Center(child: CircularProgressIndicator())
//               : LayoutBuilder(
//             builder: (context, constraints) {
//               return SingleChildScrollView(
//                 padding: const EdgeInsets.all(16),
//                 child: ConstrainedBox(
//                   constraints: BoxConstraints(
//                     minHeight: constraints.maxHeight,
//                   ),
//                   child: IntrinsicHeight(
//                     child: Form(
//                       key: _formKey,
//                       child: Column(
//                         children: [
//                           // Image Section
//                           Column(
//                             children: [
//                               Container(
//                                 width: 150,
//                                 height: 150,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(color: Colors.grey),
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: _selectedImage != null
//                                     ? ClipRRect(
//                                   borderRadius: BorderRadius.circular(8),
//                                   child: Image.file(
//                                     _selectedImage!,
//                                     width: 150,
//                                     height: 150,
//                                     fit: BoxFit.cover,
//                                     errorBuilder: (context, error, stackTrace) {
//                                       return const Icon(Icons.error, size: 50);
//                                     },
//                                   ),
//                                 )
//                                     : const Column(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     Icon(Icons.photo, size: 50, color: Colors.grey),
//                                     SizedBox(height: 8),
//                                     Text(
//                                       "No Image",
//                                       style: TextStyle(color: Colors.grey),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               const SizedBox(height: 10),
//                               ElevatedButton.icon(
//                                 onPressed: _chooseImage,
//                                 icon: const Icon(Icons.photo_library),
//                                 label: const Text("Choose Image"),
//                               ),
//                             ],
//                           ),
//
//                           const SizedBox(height: 20),
//
//                           // Form Fields
//                           Expanded(
//                             child: Column(
//                               children: [
//                                 TextFormField(
//                                   controller: _nametextController,
//                                   decoration: const InputDecoration(
//                                     labelText: 'Enter Name',
//                                     border: OutlineInputBorder(),
//                                     prefixIcon: Icon(Icons.person),
//                                   ),
//                                   validator: (value) {
//                                     if (value == null || value.trim().isEmpty) {
//                                       return 'Name is required';
//                                     }
//                                     if (value.trim().length < 2) {
//                                       return 'Name must be at least 2 characters';
//                                     }
//                                     return null;
//                                   },
//                                 ),
//                                 const SizedBox(height: 16),
//
//                                 TextFormField(
//                                   controller: _detailstextController,
//                                   decoration: const InputDecoration(
//                                     labelText: 'Enter Details',
//                                     border: OutlineInputBorder(),
//                                     prefixIcon: Icon(Icons.group),
//                                   ),
//                                   validator: (value) {
//                                     if (value == null || value.trim().isEmpty) {
//                                       return 'Details is required';
//                                     }
//                                     return null;
//                                   },
//                                 ),
//                                 const SizedBox(height: 16),
//                                 TextFormField(
//                                   controller: _languagetextController,
//                                   decoration: const InputDecoration(
//                                     labelText: 'Enter Language',
//                                     border: OutlineInputBorder(),
//                                     prefixIcon: Icon(Icons.group),
//                                   ),
//                                   validator: (value) {
//                                     if (value == null || value.trim().isEmpty) {
//                                       return 'Language is required';
//                                     }
//                                     return null;
//                                   },
//                                 ),
//                                 const SizedBox(height: 16),
//                                 TextFormField(
//                                   controller: _establishedyearController,
//                                   decoration: const InputDecoration(
//                                     labelText: 'Enter Established Year',
//                                     border: OutlineInputBorder(),
//
//                                     prefixIcon: Icon(Icons.group),
//                                   ),
//                                   keyboardType: TextInputType.number,
//                                   validator: (value) {
//                                     if (value == null || value.trim().isEmpty) {
//                                       return 'Year is required';
//                                     }
//                                     return null;
//                                   },
//                                 ),
//                                 const SizedBox(height: 16),
//
//                                 TextFormField(
//                                   controller: _pricetextController,
//                                   decoration: const InputDecoration(
//                                     labelText: 'Enter Price',
//                                     border: OutlineInputBorder(),
//                                     prefixIcon: Icon(Icons.cake),
//                                   ),
//                                   keyboardType: TextInputType.number,
//                                   validator: (value) {
//                                     if (value == null || value.trim().isEmpty) {
//                                       return 'Price is required';
//                                     }
//
//
//                                     return null;
//                                   },
//                                 ),
//                               ],
//                             ),
//                           ),
//
//                           const SizedBox(height:14),
//
//                           // Buttons Section - Always visible at bottom
//                           Column(
//                             children: [
//                               SizedBox(
//                                 width: double.infinity,
//                                 height: 50,
//                                 child: ElevatedButton(
//                                   onPressed: _isLoading ? null : _sendData,
//                                   child: _isLoading
//                                       ? const Row(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     children: [
//                                       SizedBox(
//                                         width: 20,
//                                         height: 20,
//                                         child: CircularProgressIndicator(
//                                           strokeWidth: 2,
//                                           valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
//                                         ),
//                                       ),
//                                       SizedBox(width: 10),
//                                       Text("Submitting..."),
//                                     ],
//                                   )
//                                       : const Text("Submit"),
//                                 ),
//                               ),
//
//                               const SizedBox(height: 16),
//
//                               SizedBox(
//                                 width: double.infinity,
//                                 height: 50,
//                                 child: ElevatedButton(
//                                   onPressed: () {
//                                     Navigator.push(
//                                       context,
//                                       MaterialPageRoute(
//                                         builder: (context) => oldstd_viewbookPage(title: 'Your Books'),
//                                       ),
//                                     );
//                                   },
//                                   style: ElevatedButton.styleFrom(
//                                     backgroundColor: Colors.green,
//                                     foregroundColor: Colors.white,
//                                   ),
//                                   child: const Row(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     children: [
//                                       Icon(Icons.group),
//                                       SizedBox(width: 8),
//                                       Text('View Your Books'),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//
//                               const SizedBox(height: 20),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
//
//   @override
//   void dispose() {
//     _nametextController.dispose();
//     _pricetextController.dispose();
//     _detailstextController.dispose();
//     _languagetextController.dispose();
//     _establishedyearController.dispose();
//     super.dispose();
//   }
// }


import 'dart:convert';
import 'dart:io';

import 'package:flut_college_library/old_student/view_addedbooks.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

import 'home.dart';

void main() {
  runApp(oldstd_addbook());
}

class oldstd_addbook extends StatelessWidget {
  const oldstd_addbook({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Add Book',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF26A69A),
        ),
        useMaterial3: true,
      ),
      home: oldstd_addbookPage(title: 'Add Book'),
    );
  }
}

class oldstd_addbookPage extends StatefulWidget {
  const oldstd_addbookPage({super.key, required this.title});

  final String title;

  @override
  State<oldstd_addbookPage> createState() => oldstd_addbookPageState();
}

class oldstd_addbookPageState extends State<oldstd_addbookPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nametextController = TextEditingController();
  final TextEditingController _pricetextController = TextEditingController();
  final TextEditingController _detailstextController = TextEditingController();
  final TextEditingController _languagetextController = TextEditingController();
  final TextEditingController _establishedyearController = TextEditingController();
  File? _selectedImage;
  bool _isLoading = false;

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
    if (!_formKey.currentState!.validate()) {
      Fluttertoast.showToast(msg: "Please fix errors in the form");
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      String name = _nametextController.text.trim();
      String price = _pricetextController.text.trim();
      String details = _detailstextController.text.trim();
      String language = _languagetextController.text.trim();
      String establishedyear = _establishedyearController.text.trim();

      SharedPreferences sh = await SharedPreferences.getInstance();
      String? url = sh.getString('url');
      String lid = sh.getString('lid') ?? '';

      if (url == null) {
        Fluttertoast.showToast(msg: "Server URL not found.");
        return;
      }

      final uri = Uri.parse('$url/oldstd_addBook/');
      var request = http.MultipartRequest('POST', uri);

      request.fields['name'] = name;
      request.fields['price'] = price;
      request.fields['details'] = details;
      request.fields['language'] = language;
      request.fields['establishedyear'] = establishedyear;
      request.fields['lid'] = lid;

      if (_selectedImage != null) {
        if (await _selectedImage!.exists()) {
          request.files.add(
            await http.MultipartFile.fromPath(
              'photo',
              _selectedImage!.path,
              filename: 'old_book_${DateTime.now().millisecondsSinceEpoch}.jpg',
            ),
          );
        } else {
          Fluttertoast.showToast(msg: "Selected image file not found");
        }
      }

      var response = await request.send();
      var respStr = await response.stream.bytesToString();
      var data = jsonDecode(respStr);

      if (response.statusCode == 200) {
        if (data['status'] == 'ok') {
          Fluttertoast.showToast(msg: "Submitted successfully.");
          _clearForm();
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const oldstd_homePage()),
          );
        } else {
          Fluttertoast.showToast(msg: "Submission failed: ${data['message'] ?? 'Unknown error'}");
        }
      } else {
        Fluttertoast.showToast(msg: "Server error: ${response.statusCode}");
      }
    } catch (e) {
      print("Error sending data: $e");
      Fluttertoast.showToast(msg: "Error: ${e.toString()}");
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _clearForm() {
    _nametextController.clear();
    _pricetextController.clear();
    _detailstextController.clear();
    _languagetextController.clear();
    _establishedyearController.clear();
    setState(() {
      _selectedImage = null;
    });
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
            // SliverToBoxAdapter(
            //   child: Container(
            //     padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
            //     decoration: const BoxDecoration(
            //       gradient: LinearGradient(
            //         begin: Alignment.topLeft,
            //         end: Alignment.bottomRight,
            //         colors: [
            //           Color(0xFF26A69A),
            //           Color(0xFF4DB6AC),
            //         ],
            //       ),
            //       borderRadius: BorderRadius.only(
            //         bottomLeft: Radius.circular(32),
            //         bottomRight: Radius.circular(32),
            //       ),
            //     ),
            //     // child: Column(
            //     //   children: [
            //     //     Row(
            //     //       children: [
            //     //         IconButton(
            //     //           onPressed: () {
            //     //             Navigator.pushReplacement(
            //     //               context,
            //     //               MaterialPageRoute(builder: (context) => const oldstd_homePage()),
            //     //             );
            //     //           },
            //     //           icon: Container(
            //     //             padding: const EdgeInsets.all(8),
            //     //             decoration: BoxDecoration(
            //     //               color: Colors.white.withOpacity(0.2),
            //     //               shape: BoxShape.circle,
            //     //             ),
            //     //             child: const Icon(
            //     //               Icons.arrow_back_ios_new_rounded,
            //     //               size: 18,
            //     //               color: Colors.white,
            //     //             ),
            //     //           ),
            //     //         ),
            //     //         const SizedBox(width: 8),
            //     //         Expanded(
            //     //           child: Text(
            //     //             widget.title,
            //     //             style: const TextStyle(
            //     //               fontSize: 24,
            //     //               fontWeight: FontWeight.w700,
            //     //               color: Colors.white,
            //     //             ),
            //     //           ),
            //     //         ),
            //     //       ],
            //     //     ),
            //     //     const SizedBox(height: 8),
            //     //     const Text(
            //     //       'Add your book details',
            //     //       style: TextStyle(
            //     //         fontSize: 16,
            //     //         color: Colors.white70,
            //     //         fontWeight: FontWeight.w500,
            //     //       ),
            //     //     ),
            //     //   ],
            //     // ),
            //   ),
            // ),
            // Form Content
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Material(
                  borderRadius: BorderRadius.circular(24),
                  elevation: 2,
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          // Image Section
                          GestureDetector(
                            onTap: _chooseImage,
                            child: Container(
                              width: 150,
                              height: 150,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF5F5F5),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: const Color(0xFFE0E0E0),
                                  width: 2,
                                ),
                              ),
                              child: _selectedImage != null
                                  ? ClipRRect(
                                borderRadius: BorderRadius.circular(18),
                                child: Image.file(
                                  _selectedImage!,
                                  width: 150,
                                  height: 150,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.error_outline_rounded,
                                            size: 40, color: Colors.grey),
                                        SizedBox(height: 8),
                                        Text("Error loading image",
                                            style: TextStyle(fontSize: 12, color: Colors.grey)),
                                      ],
                                    );
                                  },
                                ),
                              )
                                  : const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.photo_library_rounded,
                                      size: 40, color: Color(0xFF26A69A)),
                                  SizedBox(height: 8),
                                  Text(
                                    "Add Book Cover",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF26A69A),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextButton.icon(
                            onPressed: _chooseImage,
                            icon: const Icon(Icons.camera_alt_rounded, size: 18),
                            label: const Text(
                              "Choose Image",
                              style: TextStyle(fontWeight: FontWeight.w500),
                            ),
                          ),
                          const SizedBox(height: 24),


                          _buildFormField(
                            controller: _nametextController,
                            label: 'Book Name',
                            icon: Icons.book_rounded,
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


                          _buildFormField(
                            controller: _detailstextController,
                            label: 'Book Details',
                            icon: Icons.description_rounded,
                            maxLines: 3,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Book details are required';
                              }
                              if (value.trim().length < 10) {
                                return 'Please provide more detailed description';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),


                          _buildFormField(
                            controller: _languagetextController,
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


                          _buildFormField(
                            controller: _establishedyearController,
                            label: 'Published Year',
                            icon: Icons.calendar_today_rounded,
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Published year is required';
                              }
                              if (value.trim().length != 4) {
                                return 'Year must be 4 digits';
                              }
                              final year = int.tryParse(value);
                              if (year == null) {
                                return 'Please enter a valid year';
                              }
                              if (year > 2050) {
                                return 'Year cannot be greater than 2050';
                              }
                              if (year < 1700) {
                                return 'Year cannot be less than 1700';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),

                          // Price Field
                          _buildFormField(
                            controller: _pricetextController,
                            label: 'Price (₹)',
                            icon: Icons.currency_rupee,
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
                          const SizedBox(height: 32),


                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: ElevatedButton(
                              onPressed: _isLoading ? null : _sendData,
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
                                    "Adding Book...",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              )
                                  : const Text(
                                "Add Book",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),

                          // View Books Button
                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: OutlinedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => oldstd_viewbookPage(title: 'Your Books'),
                                  ),
                                );
                              },
                              style: OutlinedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                side: const BorderSide(color: Color(0xFF26A69A)),
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.library_books_rounded,
                                    size: 20,
                                    color: Color(0xFF26A69A),
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    "View Your Books",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF26A69A),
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
            ),
            const SliverToBoxAdapter(
              child: SizedBox(height: 20),
            ),
          ],
        ),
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

  @override
  void dispose() {
    _nametextController.dispose();
    _pricetextController.dispose();
    _detailstextController.dispose();
    _languagetextController.dispose();
    _establishedyearController.dispose();
    super.dispose();
  }
}