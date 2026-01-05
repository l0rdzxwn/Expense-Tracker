import 'package:expense_tracker/pages/HomePage.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracker/services/AccountServices.dart';

class LoginPage extends StatelessWidget {

  final TextEditingController userField = TextEditingController();
  final TextEditingController passField = TextEditingController();
  String? username;
  LoginPage({super.key});
  @override
  Widget build(BuildContext context) {
 
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Welcome Back,",
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const Text(
                "Please sign in to continue.",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 40),
              _emailField(),
              const SizedBox(height: 20),
              _passwordField(),
              const SizedBox(height: 10),
              _forgotPassTxt(),
              const SizedBox(height: 30),
              _loginButton(context),
            ],
          ),
        ),
      ),
    );
  }

  Align _forgotPassTxt() {
    return Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {}, 
                child: const Text("Forgot Password?"),
              ),
            );
  }

  SizedBox _loginButton(BuildContext context) {
    return SizedBox(
              width: double.infinity,
              height: 55,
              child: FilledButton(
                onPressed: () async{
                  bool isVerified = await  AccountServices.verifyCredentials(userField.text,passField.text);
                  int balance = await AccountServices.getBalance(userField.text);
                  if(isVerified){
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => HomePage(username:userField.text)),
                    );
                  }else{
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Incorrect password or username. Please try again."),
                        duration: Duration(seconds: 2),
                        )
                      );
                  }

                  
                },
                style: FilledButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text("Login", style: TextStyle(fontSize: 18)),
              ),
            );
  }

  TextField _passwordField() {
    return TextField(
              controller: passField,
              obscureText: true, // Hides the text
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.lock_outline),
                labelText: "Password",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            );
  }

  TextField _emailField() {
    return TextField(
              controller: userField,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.email_outlined),
                labelText: "Email",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            );
  }
}