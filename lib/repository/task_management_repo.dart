import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_ui_class/models/task_data_model.dart';
import 'package:flutter_ui_class/utils/constant.dart';

class TaskManagementRepo {
  final FirebaseFirestore firebase = FirebaseFirestore.instance;

  Future<bool> addTask(TaskDataModel taskModel) async {
    try {
      await firebase
          .collection(AppCont.taskCollection)
          .add(taskModel.toJson())
          .then((value) {
            firebase.collection(AppCont.taskCollection).doc(value.id).update({
              "id": value.id,
            });
          });
      return true;
    } catch (e) {
      print(e);
      return false;
    }
  }
}
