import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/route_manager.dart';
import 'package:mytech/data/model/courses.dart';

class CoursesdetailsConterller extends GetxController {

late Coursemodel coursemodel;


  
  @override
  void onInit() {
    coursemodel=Get.arguments["coursesdata"];
    super.onInit();
  }
  
}