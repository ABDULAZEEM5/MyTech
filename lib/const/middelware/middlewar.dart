import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:mytech/const/constans/approutes.dart';
import 'package:mytech/const/servies/servies.dart';

class Mymiddleware extends GetMiddleware {
  Myserives myserives = Get.find();
  @override
  int? priority ;

  @override
  RouteSettings? redirect(String? route) {
     if (myserives.sharedPre.getString("step") =="2") {
      return RouteSettings(name: Approutes.homepage);
    }
     if (myserives.sharedPre.getString("step") =="1") {
      return RouteSettings(name: Approutes.login);
    }
    return null;
  }
}
