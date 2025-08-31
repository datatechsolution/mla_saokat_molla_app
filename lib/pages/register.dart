import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:sarasari_saokat/constants/urls.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final TextEditingController fullnameController = TextEditingController();

  bool isLoading = false;
  String? errorMessage;

  Future<void> _register(String username, String password, String fullname) async {
  setState(() {
    isLoading = true;
    errorMessage = null;
  });

  try {
    final response = await http.post(
      Uri.parse(Appurls.registerurl), // Your Django register API
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'username': username,
        'password': password,
        'fullname': fullname,
      }),
    );

    if (response.statusCode == 201) {
      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Registration successful. Check your email to activate your account."),
        ),
      );

      // Optional: Navigate to login screen
      Navigator.pushReplacementNamed(context, '/login');
    } else {
      final data = jsonDecode(response.body);
      print(data);
      setState(() {
        isLoading = false;
        errorMessage = data['detail'] ?? "Registration failed. Try again.";
      });
    }
  } catch (e) {
    setState(() {
      isLoading = false;
      errorMessage = "Network error. Please try again.";
    });
    print("Registration error: $e");
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
          child: Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Image
                                ClipOval(
                                  child: Image.asset(
                                  "assets/images/saokat.png",
                                  width: 170,
                                  height: 170,
                                  fit: BoxFit.contain,
                                ),
                              ),
                      const SizedBox(height: 18),
              
                      // Title
                      const Text(
                        'আপনার MLA',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      const Text(
                        '                             আপনার সাথে , আপনার পাশে ',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.green),
                      ),
                      const SizedBox(height: 24),
              
                      // Username
                      TextFormField(
                        keyboardType: TextInputType.emailAddress,
                        controller: usernameController,
                        decoration: const InputDecoration(
                          
                          labelText: 'Email ',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) =>
                            value == null || value.isEmpty ? 'Enter Email' : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        keyboardType: TextInputType.name,
                        controller: fullnameController,
                        decoration: const InputDecoration(
                          
                          labelText: 'Full Name ',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) =>
                            value == null || value.isEmpty ? 'Enter Full Name' : null,
                      ),
                      const SizedBox(height: 16),
              
                      // Password
                      TextFormField(
                        controller: passwordController,
                        obscureText: true,
                        decoration: const InputDecoration(
                          labelText: 'Password',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) =>
                            value == null || value.isEmpty ? 'Enter password' : null,
                      ),
                      const SizedBox(height: 24),
                      TextFormField(
                        controller: confirmPasswordController,
                        obscureText: true,
                        decoration: const InputDecoration(
                          labelText: 'ConfirmPassword',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Enter confirm password';
                          }
                          if (value != passwordController.text) {
                            return 'Passwords do not match';
                          }
                          return null;
                        }
                            
                      ),
                      const SizedBox(height: 24),
              
                      // Error message
                      if (errorMessage != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Text(
                            errorMessage!,
                            style: const TextStyle(color: Colors.red),
                          ),
                        ),
              
                      // Submit Button or Loader
                      isLoading
                          ? const CircularProgressIndicator()
                          : GestureDetector(
                              onTap: () {
                                if (_formKey.currentState!.validate()) {
                                  _register(usernameController.text,
                                      passwordController.text, fullnameController.text);
                                }
                              },
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                decoration: BoxDecoration(
                                  color: Colors.blue,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                alignment: Alignment.center,
                                child: const Text(
                                  'Register',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
      
                            ),
                            SizedBox(height: 24,)
                            ,Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                    const Text(
                      'Already have an account? ',
                      style: TextStyle(fontSize: 16),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () {
                        // Navigate to login page
                        Navigator.pushReplacementNamed(context, '/login');
                      },
                      child: const Text(
                        'Login',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      )
                    ),
                  ],
                            )
                    ],
                  ),
                ),
              )
              
            ],
          ),
        ),
    );
  }
}