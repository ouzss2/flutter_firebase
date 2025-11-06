import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'register_screen.dart';
import 'home_screen.dart';
import '../widgets/social_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _loading = false;

  Future<void> _loginEmail() async {
   try{
     await FirebaseAuth.instance.signInWithEmailAndPassword(email: _email.text
     , password: _password.text);
    if(mounted){
       Navigator.pushReplacement(context, MaterialPageRoute(builder:
      (context)=>HomeScreen()));
    }
   }catch(e){
    print(e);
   }
  }

  Future<void> _loginGoogle() async {
   
  }

  Future<void> _loginFacebook() async {
 
  }

  Future<void> _loginApple() async {
    
  }

  void _showError(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Error"),
        content: Text(message),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("OK")),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          margin: const EdgeInsets.all(24),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.lock_outline, size: 60, color: Colors.blue),
                  const SizedBox(height: 20),
                  const Text("Welcome Back", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 24),
                  TextField(controller: _email, decoration: const InputDecoration(labelText: "Email")),
                  const SizedBox(height: 12),
                  TextField(controller: _password, decoration: const InputDecoration(labelText: "Password"), obscureText: true),
                  const SizedBox(height: 20),
                  _loading
                      ? const CircularProgressIndicator()
                      : ElevatedButton(
                          onPressed: _loginEmail,
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 48),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: const Text("Login"),
                        ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const RegisterScreen()),
                      );
                    },
                    child: const Text("Don't have an account? Register"),
                  ),
                  const Divider(),
                  const SizedBox(height: 10),
                  SocialButton(
                    label: "Continue with Google",
                    color: Colors.red,
                    icon: Icons.g_mobiledata,
                    onPressed: _loginGoogle,
                  ),
                  const SizedBox(height: 10),
                  SocialButton(
                    label: "Continue with Facebook",
                    color: Colors.blue,
                    icon: Icons.facebook,
                    onPressed: _loginFacebook,
                  ),
                  const SizedBox(height: 10),
                  SocialButton(
                    label: "Continue with Apple",
                    color: Colors.black,
                    icon: Icons.apple,
                    onPressed: _loginApple,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
