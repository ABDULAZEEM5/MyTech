import 'package:get/get.dart';
import 'package:mytech/data/model/schedule.dart';

class ScheduledetailsConterller extends GetxController {
late ScheduleModel scheduleModel;


  
  @override
  void onInit() {
    scheduleModel=Get.arguments["Scheduledata"];
    super.onInit();
  }
  
}