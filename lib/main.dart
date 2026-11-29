import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hours_counterapp/firebase_options.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'routes/routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await dotenv.load(fileName: '.env');

  await GoogleSignIn.instance.initialize(serverClientId: dotenv.env['GOOGLE_CLIENT_ID']);

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: AppRoutes.getRoutes(),
      initialRoute: AppRoutes.initialRoute ,
      debugShowCheckedModeBanner: false,
    );
  }
}
