import 'package:event_management_app/auth.dart';
import 'package:event_management_app/constants/colors.dart';
import 'package:event_management_app/views/login.dart'; // IMPORTANT: Added this import
import 'package:flutter/material.dart';
import '../containers/custom_input_form.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView( // Prevents layout errors when keyboard opens
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 80),
              const Text("Signup", style: TextStyle(color: kLightGreen, fontSize: 32, fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              CustomInputForm(controller: _nameController, icon: Icons.person_outline, label: "Name", hint: "Enter your Name"),
              const SizedBox(height: 8),
              CustomInputForm(controller: _emailController, icon: Icons.email_outlined, label: "Email", hint: "Enter your Email"),
              const SizedBox(height: 8),
              CustomInputForm(obscureText: true, controller: _passwordController, icon: Icons.lock_outline_rounded, label: "Password", hint: "Enter your Password"),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    createUser(_nameController.text, _emailController.text, _passwordController.text).then((value) {
                      if (value == "success") {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Account Created")));
                        Future.delayed(Duration(seconds:2),()=>
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginPage())));
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(value)));
                      }
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: kLightGreen,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text("Sign Up"),
                ),
              ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap:()=>Navigator.pop(context),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Already have an Account? ", style: TextStyle(color: kLightGreen, fontSize: 16, fontWeight: FontWeight.w300)),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Text("Login", style: TextStyle(color: kLightGreen, fontSize: 16, fontWeight: FontWeight.w600)),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}