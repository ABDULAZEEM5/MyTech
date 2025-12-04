import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mytech/const/constans/approutes.dart';
import 'package:mytech/const/servies/servies.dart';
import 'package:mytech/data/statistic/onboardingdata.dart';

class OnboardingConterller extends GetxController {
  int currentpage = 0;
  late PageController pagecontroller;
   Myserives myserives = Get.find();

  onchange(val) {
    currentpage = val;
    update();
  }

  nextpage() {
    currentpage++;
    if (currentpage>onboardinglist.length-1) {
      Get.toNamed(Approutes.login);
      myserives.sharedPre.setString("step", "1");
    }
    pagecontroller.animateToPage(
      currentpage,
      duration: Duration(milliseconds: 90),
      curve: Curves.easeInOut,
    );
    update();
  }

  @override
  void onInit() {
    pagecontroller = PageController();
    super.onInit();
  }
}
