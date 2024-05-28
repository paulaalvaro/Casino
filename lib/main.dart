import 'package:casino/pantallas/login/login.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const LoginApp());
}

String username = 'Raul'; 
String lastname = 'Álvaro Iglesias'; 
String password = '1234'; 


class LoginApp extends StatelessWidget {
  const LoginApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: Login(),
    );
  }
}

