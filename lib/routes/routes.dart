import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../screens/login.dart';
import '../screens/home.dart';
import '../screens/addShiftScreen.dart';

class AppRoutes {

  static const initialRoute = '/login';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      '/login': (BuildContext context) => const  Login(),
      '/home': (BuildContext context) {
        final user = ModalRoute.of(context)!.settings.arguments as User;
        return Home(user: user);
      },
      '/add_shift':(BuildContext context) => Addshiftscreen(),
    };
  }
}