import 'package:event_management_app/auth.dart';
import 'package:event_management_app/constants/colors.dart';
import 'package:event_management_app/views/signup.dart';
import 'package:flutter/material.dart';
import '../containers/custom_input_form.dart';
import 'package:event_management_app/views/homepage.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 80),
              const Text("Login", style: TextStyle(color: kLightGreen, fontSize: 32, fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              CustomInputForm(controller: _emailController, icon: Icons.email_outlined, label: "Email", hint: "Enter your Email"),
              const SizedBox(height: 8),
              CustomInputForm(controller: _passwordController, obscureText: true, icon: Icons.lock_outline_rounded, label: "Password", hint: "Enter your Password"),
              const SizedBox(height: 8),
              const Align(
                alignment: Alignment.centerRight,
                child: Text("Forget Password", style: TextStyle(color: kLightGreen, fontSize: 16, fontWeight: FontWeight.w300)),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    loginUser(_emailController.text, _passwordController.text).then((value) {
                      if (value) {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Logged In Successfully")));
                        Future.delayed(Duration(seconds:2),()=>
                         Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Homepage())));
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Login Failed")));
                      }
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: kLightGreen,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text("Login"),
                ),
              ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: ()=>Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context)=>SignupPage()
                  )
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Create a New Account? ", style: TextStyle(color: kLightGreen, fontSize: 16, fontWeight: FontWeight.w300)),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const SignupPage()));
                      },
                      child: const Text("Sign Up", style: TextStyle(color: kLightGreen, fontSize: 16, fontWeight: FontWeight.w600)),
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