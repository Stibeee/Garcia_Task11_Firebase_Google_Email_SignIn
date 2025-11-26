// main.dart x MyApp() x build
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crudnote/auth_service.dart';
import 'package:firebase_crudnote/firebase_options.dart';
import 'package:firebase_crudnote/home_page.dart';
import 'package:firebase_crudnote/login.dart';
import 'package:flutter/material.dart';

// Run | Debug | Profile
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Firebase CRUD App',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: StreamBuilder(
        stream: AuthService().userStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            ); // Scaffold
          }
          if (snapshot.hasData) {
            return HomePage();
          } else {
            return LoginPage();
          }
        }, // builder
      ), // StreamBuilder
    ); // MaterialApp
  } // build
} // MyApp