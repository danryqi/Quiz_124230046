import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:kuis_prakmobile_124230046/pages/home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final usernameC = TextEditingController();
  final passwordC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Login",
                style: TextStyle(fontSize: 46, fontWeight: FontWeight.bold, ),
              ),
              Text(
                'Welcome back to minilens'
              ),
              const SizedBox(height: 40),
              _usernameField(),
              _passField(),
              _btnLogin(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _usernameField() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 10),
      child: TextFormField(
        controller: usernameC,
        style: const TextStyle(fontWeight: FontWeight.bold),
        decoration: InputDecoration(
          hintText: "Username",
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: Colors.deepOrangeAccent, width: 2),
          ),
        ),
      ),
    );
  }

  Widget _passField() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 10),
      child: TextFormField(
        controller: passwordC,
        obscureText: true,
        style: const TextStyle(fontWeight: FontWeight.bold),
        decoration: InputDecoration(
          hintText: "Password",
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: Colors.deepOrangeAccent, width: 2),
          ),
        ),
      ),
    );
  }

  Widget _btnLogin(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      width: MediaQuery.of(context).size.width,
      child: ElevatedButton(
        onPressed: () {
          _login(context);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey, // 🎨 tombol senada
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(vertical: 30),
        ),
        child: const Text(
          "LOGIN",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
    );
  }

  void _login(BuildContext context) {
    log("LOGIN");
    String username = usernameC.text.trim();
    String password = passwordC.text.trim();

    log("Username : $username");
    log("Password : $password");

    String text = "";

    if (password == "046") {
      text = "Login berhasil ✅";
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) {
            return HomePage(username: username);
          },
        ),
      );
    } else {
      text = "Login gagal ❌";
    }

    SnackBar snackBar = SnackBar(
      backgroundColor: Colors.black87,
      content: Text(
        text,
        style: const TextStyle(
          color: Colors.cyanAccent,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
