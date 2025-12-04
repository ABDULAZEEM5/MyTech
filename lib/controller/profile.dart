
import 'package:get/get.dart';
import 'package:mytech/const/constans/approutes.dart';
import 'package:mytech/const/servies/servies.dart';

class Proiflecontroller extends GetxController {
  Myserives myserives = Get.find();

  String? username;
  String? email;

  signout() {
    myserives.sharedPre.clear();
    Get.offAllNamed(Approutes.onbording);
  }

  @override
  void onInit() {
    username = myserives.sharedPre.getString("username");
    email = myserives.sharedPre.getString("email");
    super.onInit();
  }
}
