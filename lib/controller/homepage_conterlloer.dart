import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mytech/viwe/screen/home/home.dart';
import 'package:mytech/viwe/screen/mainpage/courses.dart';
import 'package:mytech/viwe/screen/mainpage/subject.dart';
import 'package:mytech/viwe/screen/profile/profile.dart';

class HomescreenConterlloer extends GetxController {
TabController? controller;
  List page = [Homepage(),Courses(), Subject(), Proifle()];

 int currentpage=0;
  changepage(val){
currentpage=val;
update();
  }

  @override
  void onInit() {
   controller;
    super.onInit();
  }
}
