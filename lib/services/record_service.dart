import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/recordmodel.dart';

class RecordService {

  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Stream<List<Record>> getRecords(String userId) {
    print(userId);
    return firestore.collection('Hours').where('userId', isEqualTo: userId).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Record.fromMap(doc.data());
      }).toList();
    });
  }

}