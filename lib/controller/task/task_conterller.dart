import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:mytech/const/classes/statusRequset.dart';
import 'package:mytech/const/constans/appcolors.dart';
import 'package:mytech/const/constans/approutes.dart';
import 'package:mytech/const/functions/Handledata.dart';
import 'package:mytech/const/servies/servies.dart';
import 'package:mytech/data/remoutdata/task/task.dart';
import 'package:open_file/open_file.dart';

class TaskConterller extends GetxController {
  String? filename;
  String? filepath;
  TextEditingController? title;
  GlobalKey<FormState> formState = GlobalKey();

  Myserives myserives = Get.find();
  StatusRequset statusRequset = StatusRequset.none;
  Taskdata taskdata = Taskdata(Get.find());

  int coursesid = 0;
  String? selectcourses;
  List<String> courses = [
    "OOP",
    "Electroic",
    "mathmatics",
    "Computer Org",
    " Commuincation",
  ];
  changeelect(vale) {
    selectcourses = vale;
      getcoursesid();
    update();
  
  }

  getcoursesid() {
    if (selectcourses == "OOP") {
      coursesid = 1;
    }
     if (selectcourses == "mathmatics") {
      coursesid = 2;
    }
     if (selectcourses == "Commuincation") {
      coursesid = 3;
    }
     if (selectcourses == "Electroic") {
      coursesid = 4;
    }
     if (selectcourses == "Computer Org") {
      coursesid = 5;
    }
    update();
  }

  insetdata() async {
    if (filename == null) return Get.snackbar("Erorr","the file cont be epmty",backgroundColor: Appcolors.white,);
    if (selectcourses == null)return Get.snackbar("Erorr","the subject cont be epmty", backgroundColor: Appcolors.white,);
    if (formState.currentState!.validate()) {
      Map data = {
        "title": title!.text,
        "file": filename,
        "coursesid": coursesid.toString(),
        "userid": myserives.sharedPre.getString("id").toString(),
      };
      statusRequset = StatusRequset.laoding;
      var respons = await taskdata.insertdata(data);
      statusRequset = handledata(respons);
      if (statusRequset == StatusRequset.success) {
        if (respons["status"] == "success") {
          Get.snackbar('Success', "the Task is upload succesfuly");
          Get.offNamed(Approutes.homepage);
        } else {
          statusRequset = StatusRequset.failure;
          Get.snackbar("Erorr", "something is wrong please try agine");
        }
      }
    }
    update();
  }

  Future<void> uploadfiles() async {
    final file = await FilePicker.platform.pickFiles(type: FileType.custom,
      allowedExtensions: ["pdf"]);
    if (file != null && file.files.single.name.isNotEmpty) {
      filename = file.files.single.name;
      filepath = file.files.single.path;
    }
    update();
  }

  void openfile(String filePath) {
    OpenFile.open(filePath);
  }

  remove() {
    filename = null;
    update();
  }

  @override
  void onInit() {
    title = TextEditingController();
    super.onInit();
  }
}
