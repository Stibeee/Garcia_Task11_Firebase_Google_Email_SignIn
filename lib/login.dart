import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';
import 'auth_service.dart';
import 'register.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
   @override
  _LoginPageState createState() => _LoginPageState();
 }
 
class _LoginPageState extends State<LoginPage> {
  final AuthService auth = AuthService();
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController passwordCtrl = TextEditingController();
  bool loading = false;
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
               // --- Login Header ---
               Text(
                 "Login",
                 style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                       fontWeight: FontWeight.bold,
                     ),
                 textAlign: TextAlign.center,
               ),
               SizedBox(height: 24),
               // --- Email Login ---
               TextField(
                 controller: emailCtrl,
                 decoration: InputDecoration(
                   labelText: "Email",
                   border: OutlineInputBorder(),
                 ), // InputDecoration
               ), // TextField
               SizedBox(height: 12),
               TextField(
                 controller: passwordCtrl,
                 obscureText: true,
                 decoration: InputDecoration(
                   labelText: "Password",
                   border: OutlineInputBorder(),
                 ), // InputDecoration
               ), // TextField
               SizedBox(height: 12),
               Align(
                 alignment: Alignment.centerRight,
                 child: TextButton(
                   child: const Text("Forgot password?"),
                   onPressed: () async {
                     final email = emailCtrl.text.trim();

                     if (email.isEmpty) {
                       ScaffoldMessenger.of(context).showSnackBar(
                         const SnackBar(
                           content: Text("Please enter your email first."),
                         ),
                       );
                       return;
                     }

                     try {
                       await auth.sendPasswordReset(email);
                       ScaffoldMessenger.of(context).showSnackBar(
                         const SnackBar(
                           content: Text(
                               "Password reset email sent. Check your inbox."),
                         ),
                       );
                     } catch (e) {
                       ScaffoldMessenger.of(context).showSnackBar(
                         const SnackBar(
                           content: Text(
                               "Failed to send reset email. Please try again."),
                         ),
                       );
                     }
                   },
                 ),
               ),
               ElevatedButton(
                 child: loading
                     ? CircularProgressIndicator(color: Colors.white)
                     : Text("Login with Email"),
                 onPressed: () async {
                   setState(() => loading = true);
                   final user = await auth.signInWithEmail(
                       emailCtrl.text, passwordCtrl.text);
                   setState(() => loading = false);

                   if (user != null) {
                     if (!user.emailVerified) {
                       ScaffoldMessenger.of(context).showSnackBar(
                         SnackBar(
                           content: Text(
                               "Please verify your email before logging in."), // Text
                         ), // SnackBar
                       ); // ScaffoldMessenger.of(context).showSnackBar
                     } else {
                       Navigator.pushReplacement(
                         context,
                         MaterialPageRoute(builder: (_) => HomePage()),
                       );
                     }
                   } else {
                     ScaffoldMessenger.of(context).showSnackBar(
                       SnackBar(
                         content: Text("Invalid email or password"),
                       ), // SnackBar
                     ); // ScaffoldMessenger.of(context).showSnackBar
                   }
                 }, // onPressed
               ), // ElevatedButton
               SizedBox(height: 24),
               Row(
                 children: [
                   Expanded(child: Divider()),
                   Padding(
                     padding: EdgeInsets.symmetric(horizontal: 8),
                     child: Text("OR"),
                   ), // Padding
                   Expanded(child: Divider()),
                 ], // children
               ), // Row
               SizedBox(height: 24),
               // --- Sign in with Google Button ---
               ElevatedButton.icon(
                 icon: Icon(Icons.login),
                 label: Text("Sign in with Google"),
                 onPressed: () async {
                   setState(() => loading = true);
                   final user = await auth.signInWithGoogle();
                   setState(() => loading = false);
                   if (user != null) {
                     Navigator.pushReplacement(
                       context,
                       MaterialPageRoute(builder: (_) => HomePage()),
                     );
                   }
                 }, // onPressed
               ), // ElevatedButton.icon
               // --- Register TextButton ---
               SizedBox(height: 12),
               TextButton(
                 child: Text("Don't have an account? Register"),
                 onPressed: () {
                   Navigator.push(
                     context,
                     MaterialPageRoute(builder: (_) => RegisterPage()),
                   );
                 }, // onPressed
               ), // TextButton
             ], // children (Column)
           ), // Column
         ), // SingleChildScrollView
       ), // Center
     ); // Scaffold
   } // build
} // _LoginPageState