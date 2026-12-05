
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hours_counterapp/datasources/record_data_source.dart';
import 'package:hours_counterapp/services/record_service.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';
import 'package:flutter/material.dart';
import '../models/recordmodel.dart';

class Home extends StatefulWidget {
 
  final User user;
  const new({super.key, required this.user});

  
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  RecordService recordService = RecordService();
  DateTime selectedDate = DateTime.now();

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
      body: StreamBuilder<List<Record>>(
        stream: recordService.getRecords(widget.user.uid), 
        builder: (context, snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          if(snapshot.hasError) {
            return const Center(
              child: Text('Error to load the data'),
            );
          }

          final records = snapshot.data ?? [];

          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  height: MediaQuery.sizeOf(context).height * 0.7,
                  child: SfCalendar(
                    onTap: (CalendarTapDetails details) {
                      if(details.targetElement == CalendarElement.calendarCell) {
                        selectedDate = details.date!;
                      }
                    },
                    view: CalendarView.month,
                    viewHeaderHeight: 30,          
                    dataSource: RecordDataSource(records) ,
                    monthViewSettings: MonthViewSettings(
                      appointmentDisplayMode: MonthAppointmentDisplayMode.indicator,
                      showAgenda: true,
                      ),
                  ),
                ),
                FloatingActionButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/add_shift', arguments: selectedDate);
                  },
                  shape: const CircleBorder(),
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  child: Icon(
                    Icons.add),  
                )
              ],
            ),
          );
      })
    );
  }
}
