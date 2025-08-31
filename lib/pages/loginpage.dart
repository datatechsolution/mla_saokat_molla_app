import 'package:flutter/material.dart';
import 'package:sarasari_saokat/constants/urls.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;
  String? errorMessage;

  Future<void> login(String username, String password) async {
  setState(() {
    isLoading = true;
    errorMessage = null;
  });

  try {
    final response = await http.post(
      Uri.parse(Appurls.loginurl), // use your API URL
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'username': username,
        'password': password,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final accessToken = data['access'];
      final refreshToken = data['refresh'];

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('access_token', accessToken);
      await prefs.setString('refresh_token', refreshToken);

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login successful")),
      );

      // Navigate to dashboard
      Navigator.pushReplacementNamed(context, '/');
    } else {
      setState(() {
        isLoading = false;
        errorMessage = "Invalid username or password";
      });
    }
  } catch (e) {
    setState(() {
      isLoading = false;
      errorMessage = "Network error. Please try again.";
    });
    print("Login error: $e");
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
                      controller: usernameController,
                      decoration: const InputDecoration(
                        labelText: 'Username',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) =>
                          value == null || value.isEmpty ? 'Enter username' : null,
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
                                login(usernameController.text,
                                    passwordController.text);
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
                                'Login',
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
                      'Don\'t have an account? ',
                      style: TextStyle(fontSize: 16),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () {
                        // Navigate to login page
                        Navigator.pushReplacementNamed(context, '/reg');
                      },
                      child: const Text(
                        'Register',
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
            ),
            Positioned(
              bottom: 0,
              left: (MediaQuery.of(context).size.width/2)-14,
              child: Center(
                child: InkWell(
                  onTap: () {
                    Navigator.pushReplacementNamed(context, "/");
                  },
                child: Text("Skip") ,
                            ),
              ))
          ],
        ),
      ),
    );
  }
}
