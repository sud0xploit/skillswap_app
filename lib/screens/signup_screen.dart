import 'package:flutter/material.dart';
import '../services/api_service.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  _SignupScreenState createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();

  bool isLoading = false;
  bool obscurePass = true;
  bool obscureConfirm = true;

  void signupUser() async {
    if (name.text.isEmpty ||
        email.text.isEmpty ||
        password.text.isEmpty ||
        confirmPassword.text.isEmpty) {
      showMsg("All fields are required");
      return;
    }

    if (password.text != confirmPassword.text) {
      showMsg("Passwords do not match");
      return;
    }

    setState(() => isLoading = true);

    var res = await ApiService.signup(
      name.text,
      email.text,
      password.text,
    );

    setState(() => isLoading = false);

    showMsg(res["message"]);

    if (res["status"] == "success") {
      Navigator.pop(context);
    }
  }

  void showMsg(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    Color primary = Color(0xFF5B5B8A);

    return Scaffold(
      backgroundColor: Color(0xFFF5F5F7),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                SizedBox(height: 40),

                // 🌙 icon
                Align(
                  alignment: Alignment.topRight,
                  child: Icon(Icons.nightlight_round, color: Colors.black54),
                ),

                SizedBox(height: 20),

                // 🔁 icon circle
                CircleAvatar(
                  radius: 45,
                  backgroundColor: Color(0xFFE6E6F0),
                  child: Icon(Icons.swap_horiz, size: 40, color: primary),
                ),

                SizedBox(height: 20),

                // Title
                Text(
                  "Skill Swap & Share",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: primary,
                  ),
                ),

                SizedBox(height: 5),

                Text(
                  "Create your account",
                  style: TextStyle(color: Colors.grey[600]),
                ),

                SizedBox(height: 40),

                // 👤 Name
                buildField(name, "Full Name", Icons.person_outline),

                SizedBox(height: 20),

                // 📧 Email
                buildField(email, "Email", Icons.email_outlined),

                SizedBox(height: 20),

                // 🔒 Password
                buildField(
                  password,
                  "Password",
                  Icons.lock_outline,
                  isPassword: true,
                  obscure: obscurePass,
                  toggle: () {
                    setState(() => obscurePass = !obscurePass);
                  },
                ),

                SizedBox(height: 20),

                // 🔒 Confirm Password
                buildField(
                  confirmPassword,
                  "Confirm Password",
                  Icons.lock_outline,
                  isPassword: true,
                  obscure: obscureConfirm,
                  toggle: () {
                    setState(() => obscureConfirm = !obscureConfirm);
                  },
                ),

                SizedBox(height: 30),

                // 🔘 Button
                isLoading
                    ? CircularProgressIndicator()
                    : SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: signupUser,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Text("Sign Up",
                              style: TextStyle(fontSize: 16,color: Colors.white)),
                        ),
                      ),

                SizedBox(height: 20),

                // 🔗 Login link
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "Already have an account? Login",
                    style: TextStyle(
                      color: primary,
                      fontWeight: FontWeight.w500,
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

  Widget buildField(
    TextEditingController controller,
    String hint,
    IconData icon, {
    bool isPassword = false,
    bool obscure = false,
    VoidCallback? toggle,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        contentPadding: EdgeInsets.symmetric(vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(
                    obscure ? Icons.visibility_off : Icons.visibility),
                onPressed: toggle,
              )
            : null,
      ),
    );
  }
}