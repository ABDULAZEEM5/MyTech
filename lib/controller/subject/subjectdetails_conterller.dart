import 'package:get/get.dart';
class SubjectdetailsConterller extends GetxController {
late String data;


  
  @override
  void onInit() {
    data=Get.arguments["subjectdata"];
    super.onInit();
  }
  
}