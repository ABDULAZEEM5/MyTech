import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mytech/const/constans/appcolors.dart';
import 'package:mytech/const/functions/handeldatarequset.dart';
import 'package:mytech/controller/courses/courses_conterller.dart';
import 'package:mytech/linkurl.dart';

class Courses extends StatelessWidget {
  const Courses({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(CoursesConterller());
    return Scaffold(
      appBar: AppBar(title: Text("My Courses",style: TextStyle(color: Appcolors.white))),
      body: GetBuilder<CoursesConterller>(
        builder: (controller) => HandledataRequset(
          statusRequset: controller.statusRequset,
          widget: Container(
            margin: EdgeInsets.all(10),
            child: Column(
              children: List.generate(
                controller.data.length,
                (i) => GestureDetector(onTap: () {
                  controller.gotodetailse(controller.data[i]);
                },
                  child: Card(
                    color: Appcolors.white1,
                    child: Row(
                      children: [
                        Hero(
                          tag: "${controller.data[i].coursesId}",
                          child: ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(10),
                            child: SizedBox(
                              height: 80,
                              width: 130,
                              child: Image.network(
                                fit: BoxFit.fill,
                                "${Applinkurl.imagecourses}/${controller.data[i].coursesImges}",
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 6),
                        Column(
                          children: [
                            Text(
                              "${controller.data[i].coursesName}",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
