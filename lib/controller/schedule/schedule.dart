import 'package:get/get.dart';
import 'package:mytech/const/classes/statusRequset.dart';
import 'package:mytech/const/constans/approutes.dart';
import 'package:mytech/const/functions/Handledata.dart';
import 'package:mytech/data/model/schedule.dart';
import 'package:mytech/data/remoutdata/schedule/schedule.dart';

class Schedulecontroller extends GetxController {
  ScheduleData scheduleData = ScheduleData(Get.find());
  late StatusRequset statusRequset;

  List<ScheduleModel> data = [];

  getdata() async {
    statusRequset = StatusRequset.failure;
    var respons = await scheduleData.getdata({});
    statusRequset = handledata(respons);
    if (statusRequset == StatusRequset.success) {
      if (respons["status"] == "success") {
        List datacourses = respons["data"];
        data.addAll(datacourses.map((e) => ScheduleModel.fromJson(e)));
      } else {
        statusRequset = StatusRequset.failure;
      }
    }
    update();
  }

gotodetailse(data){
Get.toNamed(Approutes.scheduledetails,arguments: {"Scheduledata":data});
}

  @override
  void onInit() {
    getdata();
    super.onInit();
  }
}
