import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Addshiftscreen extends StatefulWidget {
  
  const new({super.key,});

  @override
  State<Addshiftscreen> createState() => _AddshiftscreenState();
}

class _AddshiftscreenState extends State<Addshiftscreen> {
  @override
  Widget build(BuildContext context) {
    final DateTime selectedDate = ModalRoute.of(context)!.settings.arguments as DateTime;
    return Scaffold(
      appBar: AppBar(title: Text("Add Shift")),
      body: Center(child: Text(selectedDate.toString()),),
    );

  }
}