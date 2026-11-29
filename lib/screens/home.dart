
import 'package:firebase_auth/firebase_auth.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
 
  final User user;
  const new({super.key, required this.user});

  
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome ${widget.user.displayName ?? ""}'),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(' ${widget.user.displayName ?? "User"}'), 
              accountEmail: Text(' ${widget.user.email ?? "email User"}'),
              currentAccountPicture: CircleAvatar(
                backgroundImage: NetworkImage(widget.user.photoURL!),
              ),
              decoration: const BoxDecoration(
                color: Colors.teal
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () {},
            )
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SfCalendar(
              view: CalendarView.workWeek,
            )
          ],
        ),
      ),
    );
  }
}