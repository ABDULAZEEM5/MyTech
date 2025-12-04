import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mytech/const/constans/appcolors.dart';
import 'package:mytech/const/functions/exitapp.dart';
import 'package:mytech/controller/homepage_conterlloer.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomescreenConterlloer());
    return GetBuilder<HomescreenConterlloer>(
      builder: (controllerpage) => PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          exitapp();
        },

        child: Scaffold(
          bottomNavigationBar: ConvexAppBar(
            backgroundColor: Appcolors.primarycolor,
            onTap: (i) {
              controllerpage.changepage(i);
            },
            controller: controllerpage.controller,
            initialActiveIndex: controllerpage.currentpage,
color: Colors.black87,
            items: [
              TabItem(icon: CupertinoIcons.home, title: "home"),
              TabItem(
                icon: CupertinoIcons.book, title: "courses"),
                TabItem(
                icon: CupertinoIcons.folder, title: "myfile"),
              TabItem(icon: CupertinoIcons.profile_circled, title: "profile"),
            ],
          ),
          body: controllerpage.page.elementAt(controllerpage.currentpage),
        ),
      ),
    );
  }
}
