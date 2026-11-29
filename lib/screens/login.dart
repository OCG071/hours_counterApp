import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hours_counterapp/services/auth_service.dart';

class Login extends StatefulWidget {
  const new({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  AuthService authService = AuthService();
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Image.asset(
                'assets/images/logoapp.png',
                width: 200,
                height: 200,
              ),

                ElevatedButton.icon(
                  onPressed: () async {
                  final User? user = await authService.signInWithGoogle();
          
                  if(!context.mounted) return;
          
                  if(user != null) {
                    Navigator.pushReplacementNamed(context, '/home', arguments: user);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Error to login"))
                    );
                  }
                  }, 
                  icon: FaIcon(FontAwesomeIcons.google),
                  label: Text(
                    "Continue with Google",
                    style: TextStyle(fontSize: 20),
                    ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: BorderSide(color:const Color.fromRGBO(96, 125, 139, 1)),
                    fixedSize: const Size(300,50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)
                    )
                  ),
                  )
            ],
          ),
        ),
      ) 
      );
  }
}