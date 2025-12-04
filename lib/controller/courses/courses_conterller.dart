import 'package:get/get.dart';
import 'package:mytech/const/classes/statusRequset.dart';
import 'package:mytech/const/constans/approutes.dart';
import 'package:mytech/const/functions/Handledata.dart';
import 'package:mytech/data/model/courses.dart';
import 'package:mytech/data/remoutdata/courses/courses.dart';

class CoursesConterller extends GetxController {
  CoursesDats coursesDats = CoursesDats(Get.find());
  late StatusRequset statusRequset;

  List<Coursemodel> data = [];

  getdata() async {
    statusRequset = StatusRequset.failure;
    var respons = await coursesDats.getdata({});
    statusRequset = handledata(respons);
    if (statusRequset == StatusRequset.success) {
      if (respons["status"] == "success") {
        List datacourses = respons["data"];
        data.addAll(datacourses.map((e) => Coursemodel.fromJson(e)));
      } else {
        statusRequset = StatusRequset.failure;
      }
    }
    update();
  }

gotodetailse(data){
Get.toNamed(Approutes.coursesdetails,arguments: {"coursesdata":data});
}

  @override
  void onInit() {
    getdata();
    super.onInit();
  }
}
