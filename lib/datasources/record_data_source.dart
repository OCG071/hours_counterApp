import 'dart:ui';

import 'package:syncfusion_flutter_calendar/calendar.dart';

import '../models/recordmodel.dart';

class RecordDataSource extends CalendarDataSource {
  RecordDataSource(List<Record> source){
    appointments = source;
  }

  @override
  DateTime getStartTime(int index) {
    return appointments![index].hourIn;
  }

  @override
  DateTime getEndTime(int index) {
    return appointments![index].hourOut;
  }

  @override
  String getSubject(int index) {
    return appointments![index].recordName;
  }

  @override
  Color getColor(int index) {
    return appointments![index].background;
  }

  String getIdUser(int index) {
    return appointments![index].idUser;
  }
}