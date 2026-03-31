import 'package:flutter/material.dart';
import 'package:skillswap_app/screens/home_screen.dart';
import '../services/api_service.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  bool isLoading = false;
  bool obscurePassword = true;

  void loginUser() async {
    setState(() => isLoading = true);

    var res = await ApiService.login(email.text, password.text);

    setState(() => isLoading = false);

    if (res["status"] == "success") {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (_) => HomeScreen(user: res["user"]),
    ),
  );
}else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(res["message"])));
    }
  }

  @override
  Widget build(BuildContext context) {
    Color primary = Color(0xFF5B5B8A);

    return Scaffold(
      backgroundColor: Color.fromARGB(255, 103, 26, 170),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                SizedBox(height: 40),

                // 🌙 Dark mode icon (UI only)
                Align(
                  alignment: Alignment.topRight,
                  child: Icon(Icons.nightlight_round, color: Colors.black54),
                ),

                SizedBox(height: 20),

                // 🔁 Circle Icon
                CircleAvatar(
                  radius: 45,
                  backgroundColor: Color.fromARGB(255, 165, 165, 240),
                  child: Icon(Icons.swap_horiz, size: 40, color: primary),
                ),

                SizedBox(height: 20),

                // Title
                Text(
                  "Skill Swap & Share",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                SizedBox(height: 5),

                Text(
                  "Welcome back!",
                  style: TextStyle(color: const Color.fromARGB(255, 182, 180, 180)),
                ),

                SizedBox(height: 40),

                // 📧 Email Field
                TextField(
                  controller: email,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.email_outlined),
                    hintText: "Email",
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: EdgeInsets.symmetric(vertical: 18),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // 🔒 Password Field
                TextField(
                  controller: password,
                  obscureText: obscurePassword,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock_outline),
                    hintText: "Password",
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: EdgeInsets.symmetric(vertical: 18),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(obscurePassword
                          ? Icons.visibility_off
                          : Icons.visibility),
                      onPressed: () {
                        setState(() {
                          obscurePassword = !obscurePassword;
                        });
                      },
                    ),
                  ),
                ),

                SizedBox(height: 30),

                // 🔘 Login Button
                isLoading
                    ? CircularProgressIndicator()
                    : SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: loginUser,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primary,
                            foregroundColor: Colors.white,
                            textStyle: TextStyle(fontSize: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Text("Login"),
                        ),
                      ),

                SizedBox(height: 20),

                // 🔗 Signup Link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have an account? "),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => SignupScreen()),
                        );
                      },
                      child: Text(
                        "Sign Up",
                        style: TextStyle(
                          color: primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 10),               
              ],
            ),
          ),
        ),
      ),
    );
  }
}