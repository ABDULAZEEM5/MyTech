import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mytech/const/constans/appcolors.dart';
import 'package:mytech/const/functions/handeldatarequset.dart';
import 'package:mytech/controller/subject/subject_conterller.dart';

class Subject extends StatelessWidget {
  const Subject({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SubjectConterller());
    return Scaffold(
      appBar: AppBar(
        title: Text("Subject", style: TextStyle(color: Appcolors.white)),
      ),
      body: GetBuilder<SubjectConterller>(
        builder: (controller) => HandledataRequset(
          statusRequset: controller.statusRequset,
          widget: Container(
            color: Appcolors.white,
            margin: EdgeInsets.all(10),
            child: ListView(
              children: [
                SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                  child: Row(
                    spacing: 5,
                    children: [
                       GestureDetector(
                        onTap: () {
                           controller.filterdatasubject('');
                        },
                        child: Container(
                          alignment: Alignment.center,
                          width: 120,
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(17),
                            color: Appcolors.scondecolor,
                          ),
                          child: Text(
                            "All",
                            style: TextStyle(
                              color: Appcolors.white,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                       GestureDetector(
                        onTap: () {
                          controller.filterdatasubject('oop');
                        },
                        child: Container(
                          alignment: Alignment.center,
                          width: 120,
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(17),
                            color: Appcolors.scondecolor,
                          ),
                          child: Text(
                            "oop",
                            style: TextStyle(
                              color: Appcolors.white,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                       GestureDetector(
                        onTap: () { controller.filterdatasubject('communication');},
                        child: Container(
                          alignment: Alignment.center,
                          width: 125,
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(17),
                            color: Appcolors.scondecolor,
                          ),
                          child: Text(
                            "Communication",
                            style: TextStyle(
                              color: Appcolors.white,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () { controller.filterdatasubject('mathematic');},
                        child: Container(
                          alignment: Alignment.center,
                          width: 120,
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(17),
                            color: Appcolors.scondecolor,
                          ),
                          child: Text(
                            "mathematic",
                            style: TextStyle(
                              color: Appcolors.white,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () { controller.filterdatasubject('computer');},
                        child: Container(
                          alignment: Alignment.center,
                          width: 120,
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(17),
                            color: Appcolors.scondecolor,
                          ),
                          child: Text(
                            "computer",
                            style: TextStyle(
                              color: Appcolors.white,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                     GestureDetector(
                        onTap: () { controller.filterdatasubject('electronic');},
                        child: Container(
                          alignment: Alignment.center,
                          width: 120,
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(17),
                            color: Appcolors.scondecolor,
                          ),
                          child: Text(
                            "electronic",
                            style: TextStyle(
                              color: Appcolors.white,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Column(
                  children: List.generate(
                    controller.filterdata.length,
                    (i) => GestureDetector(
                      onTap: () {
                        controller.gotodetailse(controller.filterdata[i]['subject_file']);
                      },
                      child: Container(
                        height: 60,
                        child: Container(
                          margin: EdgeInsets.only(bottom: 5),
                          decoration: BoxDecoration(
                            color: Appcolors.white1,
                            // color: const Color.fromARGB(153, 249, 228, 228),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                size: 40,
                                Icons.picture_as_pdf,
                                color: Colors.red,
                              ),
                              SizedBox(width: 6),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "${controller.filterdata[i]['subject_name']}",
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyLarge,
                                  ),
                                  Text(
                                    "${controller.filterdata[i]['subject_title']}",
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyMedium,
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
