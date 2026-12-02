import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';

class Record {

  Record({
    required this.recordName, 
    required this.hourIn, 
    required this.hourOut, 
    required this.background, 
    required this.idUser
  });

  String recordName;
  DateTime hourIn;
  DateTime hourOut;
  Color background;
  String idUser;

  factory Record.fromMap(Map<String, dynamic> data) {
    return Record(
      recordName: data['recordName'] ?? '',
      hourIn: (data['hourIn'] as Timestamp).toDate(),
      hourOut: (data['hourOut'] as Timestamp).toDate(),
      background: Color(data['background'] ?? 0xFF0F8644),
      idUser: data['userId']
    );
  }
  
}