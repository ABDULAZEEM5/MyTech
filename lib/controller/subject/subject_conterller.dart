import 'package:get/get.dart';
import 'package:mytech/const/classes/statusRequset.dart';
import 'package:mytech/const/constans/approutes.dart';
import 'package:mytech/const/functions/Handledata.dart';
import 'package:mytech/data/remoutdata/subject/subject.dart';

class SubjectConterller extends GetxController {
  SubjectData subjectData = SubjectData(Get.find());
  late StatusRequset statusRequset;

  List data = [];
  List filterdata = [];

  filterdatasubject(String keyword) {
    filterdata = data.where((subject) {
      final titel = subject['subject_name'].toString().toLowerCase();
      final input = keyword.toLowerCase();
      return titel.contains(input);
    }).toList();
    update();
  }

  getdata() async {
    statusRequset = StatusRequset.failure;
    var respons = await subjectData.getdata({});
    statusRequset = handledata(respons);
    print("///////////////////////$respons/////////////////////////");
    if (statusRequset == StatusRequset.success) {
      if (respons["status"] == "success") {
       // List datasubject = respons["data"];
     
        data.addAll(respons["data"]);
           print("///////////////////////$data/////////////////////////");
      } else {
        statusRequset = StatusRequset.failure;
      }
    }
    update();
  }

  gotodetailse(data) {
    Get.toNamed(Approutes.subjectdetails, arguments: {"subjectdata": data});
  }

  @override
  void onInit() {
    getdata();
    filterdata = data;
    super.onInit();
  }
}
