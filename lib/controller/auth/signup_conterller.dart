import 'package:flutter/widgets.dart';

import 'package:get/get.dart';
import 'package:mytech/const/classes/statusRequset.dart';
import 'package:mytech/const/constans/approutes.dart';
import 'package:mytech/const/functions/Handledata.dart';
import 'package:mytech/data/remoutdata/auth/signup.dart';

class Signupconteroller extends GetxController {
  StatusRequset statusRequset = StatusRequset.none;
  Signupdata signupdata = Signupdata(Get.find());

  GlobalKey<FormState> formState = GlobalKey();

  late TextEditingController username;
  late TextEditingController email;
  late TextEditingController password;
  late TextEditingController phone;

  getdata() async {
    if (formState.currentState!.validate()) {
      statusRequset = StatusRequset.laoding;
      Map data = {
        "username": username.text,
        "phone": phone.text,
        "email": email.text.replaceAll(" ", ""),
        "password": password.text.replaceAll(" ", ""),
      };
      var respons = await signupdata.getsigndata(data);
      statusRequset = handledata(respons);

      if (statusRequset == StatusRequset.success) {
        if (respons["status"] == "success") {
          Get.defaultDialog(
              title: "succes", content: Text("account has created"));
          Get.offAllNamed(Approutes.successceartaCount);
        } else {
          Get.defaultDialog(
              title: "woring", content: Text("email or phone as alrady exist"));
          statusRequset = StatusRequset.failure;
        }
      }
    }
    update();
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

  gettologin() {
    Get.offNamed(Approutes.login);
  }

  @override
  void onInit() {
    username = TextEditingController();
    email = TextEditingController();
    phone = TextEditingController();
    password = TextEditingController();

    super.onInit();
  }
}
