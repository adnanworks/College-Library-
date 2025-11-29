// import 'dart:convert';
//
//
// import 'package:flut_college_library/current_student/view_feedbacks.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_rating_bar/flutter_rating_bar.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// import 'home.dart';
//
//
// void main() {
//   runApp(const cstd_addFeedback());
// }
//
// class cstd_addFeedback extends StatelessWidget {
//   const cstd_addFeedback({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Add Review',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       home: const cstd_addFeedbackPage(title: 'Add Review'),
//     );
//   }
// }
//
// class cstd_addFeedbackPage extends StatefulWidget {
//   const cstd_addFeedbackPage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<cstd_addFeedbackPage> createState() => cstd_addFeedbackPageState();
// }
//
// class cstd_addFeedbackPageState extends State<cstd_addFeedbackPage> {
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   final TextEditingController _nametextController = TextEditingController();
//   bool _isLoading = false;
//   double _rating = 3.0; // Default rating value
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
//
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String? url = sh.getString('url');
//       String lid = sh.getString('lid') ?? '';
//
//
//       if (url == null) {
//         Fluttertoast.showToast(msg: "Server URL not found.");
//         return;
//       }
//
//       final uri = Uri.parse('$url/cstd_addFeedback/');
//       var request = http.MultipartRequest('POST', uri);
//
//       request.fields['name'] = name;
//       request.fields['lid'] = lid;
//
//       request.fields['rating'] = _rating.toString();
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
//             MaterialPageRoute(builder: (context) => const Cstd_homePage()),
//           );
//         } else {
//           Fluttertoast.showToast(
//               msg: "Submission failed: ${data['message'] ?? 'Unknown error'}");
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
//     setState(() {
//       _rating = 3.0;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const Cstd_homePage()),
//         );
//         return false;
//       },
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text(widget.title),
//           centerTitle: true,
//           backgroundColor: Theme.of(context).colorScheme.primary,
//           foregroundColor: Colors.white,
//         ),
//         body: _isLoading
//             ? const Center(child: CircularProgressIndicator())
//             : SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               children: [
//                 // ⭐ Star Rating Bar
//                 const Text(
//                   "Select Rating",
//                   style: TextStyle(
//                       fontWeight: FontWeight.bold, fontSize: 18),
//                 ),
//                 const SizedBox(height: 10),
//                 RatingBar.builder(
//                   initialRating: _rating,
//                   minRating: 1,
//                   maxRating: 5,
//                   direction: Axis.horizontal,
//                   allowHalfRating: true,
//                   itemCount: 5,
//                   itemPadding:
//                   const EdgeInsets.symmetric(horizontal: 4.0),
//                   itemBuilder: (context, _) =>
//                   const Icon(Icons.star, color: Colors.amber),
//                   onRatingUpdate: (rating) {
//                     setState(() {
//                       _rating = rating;
//                     });
//                   },
//                 ),
//                 const SizedBox(height: 20),
//                 Text(
//                   "Rating: ${_rating.toString()}",
//                   style: const TextStyle(color: Colors.grey),
//                 ),
//                 const SizedBox(height: 20),
//
//                 // Review field
//                 TextFormField(
//                   controller: _nametextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Add Feedback',
//                     border: OutlineInputBorder(),
//                     prefixIcon: Icon(Icons.comment),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'Please enter Feedback';
//                     }
//                     if (value.trim().length < 2) {
//                       return 'Field must be at least 2 characters';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 30),
//
//                 SizedBox(
//                   width: double.infinity,
//                   height: 50,
//                   child: ElevatedButton(
//                     onPressed: _isLoading ? null : _sendData,
//                     child: _isLoading
//                         ? const Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         SizedBox(
//                           width: 20,
//                           height: 20,
//                           child: CircularProgressIndicator(
//                             strokeWidth: 2,
//                             valueColor:
//                             AlwaysStoppedAnimation<Color>(
//                                 Colors.white),
//                           ),
//                         ),
//                         SizedBox(width: 10),
//                         Text("Submitting..."),
//                       ],
//                     )
//                         : const Text("Submit"),
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 ElevatedButton(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => cstd_ViewFeedbackPage(title: '')),
//                     );
//                   },
//                   child: const Text('View Added Feedbacks'),
//                   style: ElevatedButton.styleFrom(
//                     minimumSize: const Size.fromHeight(50),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   @override
//   void dispose() {
//     _nametextController.dispose();
//     super.dispose();
//   }
// }


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import 'home.dart';
import 'view_feedbacks.dart';

void main() {
  runApp(const cstd_addFeedback());
}

class cstd_addFeedback extends StatelessWidget {
  const cstd_addFeedback({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Add Review',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF26A69A),
        ),
        useMaterial3: true,
      ),
      home: const cstd_addFeedbackPage(title: 'Share Your Feedback'),
    );
  }
}

class cstd_addFeedbackPage extends StatefulWidget {
  const cstd_addFeedbackPage({super.key, required this.title});

  final String title;

  @override
  State<cstd_addFeedbackPage> createState() => cstd_addFeedbackPageState();
}

class cstd_addFeedbackPageState extends State<cstd_addFeedbackPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nametextController = TextEditingController();
  bool _isLoading = false;
  double _rating = 3.0;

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

      SharedPreferences sh = await SharedPreferences.getInstance();
      String? url = sh.getString('url');
      String lid = sh.getString('lid') ?? '';

      if (url == null) {
        Fluttertoast.showToast(msg: "Server URL not found.");
        return;
      }

      final uri = Uri.parse('$url/cstd_addFeedback/');
      var request = http.MultipartRequest('POST', uri);

      request.fields['name'] = name;
      request.fields['lid'] = lid;
      request.fields['rating'] = _rating.toString();

      var response = await request.send();
      var respStr = await response.stream.bytesToString();
      var data = jsonDecode(respStr);

      if (response.statusCode == 200) {
        if (data['status'] == 'ok') {
          Fluttertoast.showToast(msg: "Submitted successfully.");
          _clearForm();
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const Cstd_homePage()),
          );
        } else {
          Fluttertoast.showToast(
              msg: "Submission failed: ${data['message'] ?? 'Unknown error'}");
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
    setState(() {
      _rating = 3.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Cstd_homePage()),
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
            //     child: Column(
            //       crossAxisAlignment: CrossAxisAlignment.start,
            //       children: [
            //         Row(
            //           children: [
            //             IconButton(
            //               onPressed: () {
            //                 Navigator.pushReplacement(
            //                   context,
            //                   MaterialPageRoute(builder: (context) => const Cstd_homePage()),
            //                 );
            //               },
            //               icon: Container(
            //                 padding: const EdgeInsets.all(8),
            //                 decoration: BoxDecoration(
            //                   color: Colors.white.withOpacity(0.2),
            //                   shape: BoxShape.circle,
            //                 ),
            //                 child: const Icon(
            //                   Icons.arrow_back_ios_new_rounded,
            //                   size: 18,
            //                   color: Colors.white,
            //                 ),
            //               ),
            //             ),
            //             const SizedBox(width: 8),
            //             Expanded(
            //               child: Text(
            //                 widget.title,
            //                 style: const TextStyle(
            //                   fontSize: 24,
            //                   fontWeight: FontWeight.w700,
            //                   color: Colors.white,
            //                 ),
            //               ),
            //             ),
            //           ],
            //         ),
            //         const SizedBox(height: 8),
            //         const Text(
            //           'Share your experience with us',
            //           style: TextStyle(
            //             fontSize: 16,
            //             color: Colors.white70,
            //             fontWeight: FontWeight.w500,
            //           ),
            //         ),
            //       ],
            //     ),
            //   ),
            // ),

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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Rating Section
                          const Text(
                            "How would you rate your experience?",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Center(
                            child: RatingBar.builder(
                              initialRating: _rating,
                              minRating: 1,
                              maxRating: 5,
                              direction: Axis.horizontal,
                              allowHalfRating: true,
                              itemCount: 5,
                              itemSize: 40,
                              itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
                              itemBuilder: (context, _) => const Icon(
                                Icons.star_rounded,
                                color: Color(0xFFFFC107),
                              ),
                              onRatingUpdate: (rating) {
                                setState(() {
                                  _rating = rating;
                                });
                              },
                            ),
                          ),
                          const SizedBox(height: 16),
                          Center(
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE0F2F1),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                "${_rating.toStringAsFixed(1)} / 5.0",
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF26A69A),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 32),

                          // Feedback Field
                          const Text(
                            "Your Feedback",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _nametextController,
                            maxLines: 5,
                            decoration: InputDecoration(
                              hintText: 'Tell us about your experience...',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: const BorderSide(color: Color(0xFF26A69A)),
                              ),
                              filled: true,
                              fillColor: const Color(0xFFFAFAFA),
                              contentPadding: const EdgeInsets.all(16),
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter your feedback';
                              }
                              if (value.trim().length < 2) {
                                return 'Feedback must be at least 2 characters';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 32),

                          // Submit Button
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
                                    "Submitting...",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              )
                                  : const Text(
                                "Submit Feedback",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),

                          // View Feedbacks Button
                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: OutlinedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => cstd_ViewFeedbackPage(title: 'View Feedbacks')),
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
                                    Icons.reviews_rounded,
                                    size: 20,
                                    color: Color(0xFF26A69A),
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    "View All Feedbacks",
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

  @override
  void dispose() {
    _nametextController.dispose();
    super.dispose();
  }
}