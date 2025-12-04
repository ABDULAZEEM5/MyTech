import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:mytech/const/classes/statusRequset.dart';
import 'package:mytech/const/constans/approutes.dart';
import 'package:mytech/const/functions/Handledata.dart';
import 'package:mytech/const/servies/servies.dart';
import 'package:mytech/data/remoutdata/auth/signin.dart';

class Loginconteroller extends GetxController {
  GlobalKey<FormState> formState = GlobalKey();
  late TextEditingController email;
  late TextEditingController password;

  Signindata signindata = Signindata(Get.find());
  StatusRequset statusRequset = StatusRequset.none;

  Myserives myserives = Get.find();

  getdata() async {
    if (formState.currentState!.validate()) {
      statusRequset = StatusRequset.laoding;
      var respons = await signindata.getdata({
        "email": email.text.replaceAll(" ", ""),
        "password": password.text.replaceAll(" ", ""),
      });
      statusRequset = handledata(respons);
      if (statusRequset == StatusRequset.success) {
        if (respons["status"] == "success") {
          myserives.sharedPre.setString("step", "2");
          myserives.sharedPre.setString("id", "${respons['data']['user_id']}");
          myserives.sharedPre.setString(
            "username",
            "${respons["data"]["user_name"]}",
          );
          myserives.sharedPre.setString(
            "useremail",
            "${respons["data"]["user_email"]}",
          );

           Get.offAllNamed(Approutes.homepage);
        } else {
          statusRequset = StatusRequset.failure;
          Get.defaultDialog(
            title: "Errorr",
            content: const Text("email or password is wrong"),
          );
        }
      }
      update();
    }
  }

  bool t = true;
  changeviwepass() {
    if (t == true) {
      t = false;
    } else {
      t = true;
    }
    update();
  }

  gotosignup() {
    Get.offNamed(Approutes.signup);
  }

  @override
  void onInit() {
    email = TextEditingController();
    password = TextEditingController();
    super.onInit();
  }
}
