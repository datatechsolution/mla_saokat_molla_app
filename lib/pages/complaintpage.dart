import 'package:mla/constants/urls.dart';
import 'package:mla/utils/logincheck.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:date_field/date_field.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'dart:io';
import 'package:http_parser/http_parser.dart';

class ComplaintPage extends StatefulWidget {
  const ComplaintPage({super.key});

  @override
  State<ComplaintPage> createState() => _ComplaintPageState();
}

class _ComplaintPageState extends State<ComplaintPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController placeController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  DateTime? selectedDate = DateTime.now();
  List<XFile>? selectedImages = [];
  final ImagePicker _picker = ImagePicker();
  String selectedIssueType = 'Request';
  String selectedUserType = 'Local Resident';
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _checkLogin();
  }
  
  Future<void> _checkLogin() async {
    bool isLoggedIn = await checkTokens();

    if (!mounted) return;

    if (isLoggedIn) {
      Navigator.pushReplacementNamed(context, '/');
    } else {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text("Record Complaint"),
        centerTitle: true,
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          AbsorbPointer(
            absorbing: _isSubmitting,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Issue Date:", style: TextStyle(fontWeight: FontWeight.bold), textScaleFactor: 1.2),
                      DateTimeFormField(
                        decoration: const InputDecoration(labelText: 'Enter Date'),
                        firstDate: DateTime.now().add(const Duration(days: 10)),
                        lastDate: DateTime.now().add(const Duration(days: 40)),
                        initialPickerDateTime: selectedDate,
                        initialValue: selectedDate,
                        onChanged: (DateTime? value) {
                          selectedDate = value;
                        },
                      ),
                      const SizedBox(height: 12),
                      const Text("Issue Place:", style: TextStyle(fontWeight: FontWeight.bold), textScaleFactor: 1.2),
                      TextFormField(
                        controller: placeController,
                        decoration: const InputDecoration(
                          hintText: 'Example: Tambuldaha',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) => value == null || value.trim().isEmpty ? 'Place is required' : null,
                      ),
                      const SizedBox(height: 12),
                      const Text("Phone Number:", style: TextStyle(fontWeight: FontWeight.bold), textScaleFactor: 1.2),
                      TextFormField(
                        controller: phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          hintText: 'Enter your phone number',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) return 'Phone number is required';
                          if (!RegExp(r'^[0-9]{10}$').hasMatch(value.trim())) return 'Enter a valid 10-digit phone number';
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      const Text("Issue Type:", style: TextStyle(fontWeight: FontWeight.bold), textScaleFactor: 1.2),
                      DropdownButtonFormField<String>(
                        value: selectedIssueType,
                        decoration: const InputDecoration(border: OutlineInputBorder()),
                        items: ['Request', 'Complaint', 'Others'].map((String val) {
                          return DropdownMenuItem(value: val, child: Text(val));
                        }).toList(),
                        onChanged: (val) {
                          if (val != null) {
                            setState(() => selectedIssueType = val);
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      const Text("Issue Description:", style: TextStyle(fontWeight: FontWeight.bold), textScaleFactor: 1.2),
                      TextFormField(
                        controller: descriptionController,
                        maxLines: 5,
                        decoration: const InputDecoration(
                          hintText: 'Enter your text here...',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) => value == null || value.trim().isEmpty ? 'Description is required' : null,
                      ),
                      const SizedBox(height: 12),
                      const Text("Define yourself:", style: TextStyle(fontWeight: FontWeight.bold), textScaleFactor: 1.2),
                      Column(
                        children: [
                          ListTile(
                            title: const Text("Local Resident"),
                            leading: Radio<String>(
                              value: "Local Resident",
                              groupValue: selectedUserType,
                              onChanged: (value) {
                                setState(() => selectedUserType = value!);
                              },
                            ),
                          ),
                          ListTile(
                            title: const Text("Resident Outside the assembly"),
                            leading: Radio<String>(
                              value: "Resident Outside the assembly",
                              groupValue: selectedUserType,
                              onChanged: (value) {
                                setState(() => selectedUserType = value!);
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Text("Issue Images (optional):", style: TextStyle(fontWeight: FontWeight.bold), textScaleFactor: 1.2),
                      OutlinedButton.icon(
                        onPressed: () async {
                          await requestPermissions();
                          if (await Permission.photos.isGranted || await Permission.storage.isGranted) {
                            await pickImages();
                          }
                        },
                        icon: const Icon(Icons.upload_file),
                        label: const Text("Upload photos"),
                      ),
                      if (selectedImages != null && selectedImages!.isNotEmpty)
                        Wrap(
                          spacing: 8,
                          children: selectedImages!.map((img) {
                            return Image.file(File(img.path), width: 80, height: 80, fit: BoxFit.cover);
                          }).toList(),
                        ),
                      const SizedBox(height: 20),
                      Center(
                        child: InkWell(
                          onTap: handleSubmit,
                          child: Container(
                            width: MediaQuery.of(context).size.width-50,
                            
                            padding: EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(14)
                            ),
                            child: Center(
                              child: Text("Submit Complaint",textScaleFactor: 1.2, style: TextStyle(color: Colors.white),),
                            ),
                          ),
                        )
                          
                          
                       
                      ),
                      SizedBox(height: 18,)
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (_isSubmitting)
            Container(
              color: Colors.black54,
              child: const Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }

  Future<void> handleSubmit() async {
    if (_formKey.currentState?.validate() != true) return;

    setState(() => _isSubmitting = true);

    try {
    // ✅ Load access token from SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    final accessToken = prefs.getString('access_token');

    if (accessToken == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Not authenticated")),
      );
      setState(() => _isSubmitting = false);
      return;
    }

    var uri = Uri.parse(Appurls.complaintsurl);
    var request = http.MultipartRequest('POST', uri);

    // ✅ Add Authorization header
    request.headers['Authorization'] = 'Bearer $accessToken';

    // 📦 Add form fields
    request.fields['issue_date'] = selectedDate != null
        ? "${selectedDate!.year.toString().padLeft(4, '0')}-${selectedDate!.month.toString().padLeft(2, '0')}-${selectedDate!.day.toString().padLeft(2, '0')}"
        : '';
    request.fields['issue_place'] = placeController.text.trim();
    request.fields['phone'] = phoneController.text.trim();
    request.fields['issue_type'] = selectedIssueType;
    request.fields['description'] = descriptionController.text.trim();
    request.fields['user_type'] = selectedUserType;

    // 📸 Add image files
    for (var image in selectedImages ?? []) {
      request.files.add(await http.MultipartFile.fromPath(
        'images', image.path,
        contentType: MediaType('image', 'jpeg'),
      ));
    }

    var response = await request.send();

    if (response.statusCode == 200 || response.statusCode == 201) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Complaint submitted successfully")),
      );
      _formKey.currentState?.reset();
      placeController.clear();
      phoneController.clear();
      descriptionController.clear();
      setState(() {
        selectedImages = [];
        selectedIssueType = 'Request';
        selectedUserType = 'Local Resident';
        selectedDate = DateTime.now();
      });
    } else {
      final respStr = await response.stream.bytesToString();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Submission failed (${response.statusCode}): $respStr")),
      );
    }
  }  catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    } finally {
      setState(() => _isSubmitting = false);
    }
  }

  Future<void> requestPermissions() async {
    await Permission.photos.request();
    await Permission.storage.request();
  }

  Future<void> pickImages() async {
    final List<XFile>? images = await _picker.pickMultiImage();
    if (images != null && images.isNotEmpty) {
      setState(() {
        selectedImages = images;
      });
    }
  }
}
