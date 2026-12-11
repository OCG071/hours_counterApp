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
      theme: ThemeData(
        colorScheme: ColorScheme.light(
          surface: Color(0xFFFFFFFF),
          surfaceContainer: Color(0xFFF4F5F7),
          primary: Color(0xFF0052CC),
          secondary: Color(0xFF36B37E),
          onSurface: Color(0xFF172B4D),
          error: Color(0xFFDC2626),
        ),
        textTheme: Typography.blackRedwoodCity.apply(
          bodyColor: Color(0xFF172B4D) ,
        ),
        
      ),
    );
  }
}
