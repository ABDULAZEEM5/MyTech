import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mytech/controller/courses/coursesdetails_conterller.dart';
import 'package:mytech/linkurl.dart';

class Coursesdetails extends StatelessWidget {
  const Coursesdetails({super.key});

  @override
  Widget build(BuildContext context) {
    CoursesdetailsConterller conterller = Get.put(CoursesdetailsConterller());
    return Scaffold(
      body: Container(
        margin: EdgeInsets.all(10),
        child: Column(
          children: [
            SizedBox(height: 20),
            Hero(
              tag: '${conterller.coursemodel.coursesId}',
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(30),
                child: Center(
                  child: SizedBox(
                    height: 200,
                    width: double.infinity,
                    child: Image.network(
                      fit: BoxFit.fill,
                      "${Applinkurl.imagecourses}/${conterller.coursemodel.coursesImges}",
                    ),
                  ),
                ),
              ),
            ),
         SizedBox(height: 30,),
          Text("${conterller.coursemodel.coursesDetails},",style: Theme.of(context).textTheme.bodyLarge,)
          ],
        ),
      ),
    );
  }
}
