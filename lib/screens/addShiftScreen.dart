
import 'package:flutter/material.dart';


class Addshiftscreen extends StatefulWidget {
  
  const new({super.key,});

  @override
  State<Addshiftscreen> createState() => _AddshiftscreenState();
}

class _AddshiftscreenState extends State<Addshiftscreen> {

TextEditingController shift_in_datecontroller = TextEditingController();
TextEditingController shift_in_timecontroller = TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    final DateTime selectedDate = ModalRoute.of(context)!.settings.arguments as DateTime;

    final GestureDetector shift_in_time = GestureDetector(
      onTap: () {
        showTimePicker(
          context: context,
          initialTime: TimeOfDay.now())
        .then((value) {
          shift_in_timecontroller.text = '${value!.hour.toString()}:${value.minute.toString()}';
        });
      },
      child: TextField(
        controller: shift_in_timecontroller,
        enabled: false,
        decoration: InputDecoration(
          label: Text('Shift hour start'),
        ),
      ),
    );
    
    final GestureDetector shift_in_date = GestureDetector(
      onTap: () {
        showDatePicker(
          context: context,
          initialDate: selectedDate,
          firstDate: DateTime(DateTime.now().year - 100),
          lastDate: DateTime(DateTime.now().year + 1))
        .then((value) {
          shift_in_datecontroller.text = '${value!.day.toString()}/${value.month.toString()}/${value.year.toString()}'; 
        });
      },
      child: TextField(
        controller: shift_in_datecontroller,
        enabled: false,
        decoration: InputDecoration(
          label: Text('Shift date start'),
          border: OutlineInputBorder(),
        ),
      ),
    );


    return Scaffold(
      appBar: AppBar(title: Text("Add Shift")),
      body: Padding(
        padding: EdgeInsets.all(10.0),
        child: Column(
          children: [
            SizedBox(height: 10,),
            Row(
              children: [
                Expanded(child: shift_in_date),
                SizedBox(width: 10,),
                Expanded(child: shift_in_time),
              ],
            )
          ],
        ),
        )
    );

  }
}