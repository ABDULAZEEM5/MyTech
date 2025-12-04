import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mytech/const/constans/appcolors.dart';
import 'package:mytech/const/functions/handeldatarequset.dart';
import 'package:mytech/const/functions/validate.dart';
import 'package:mytech/controller/task/task_conterller.dart';
import 'package:mytech/viwe/weight/auth/costumboutton.dart';

class Mytask extends StatelessWidget {
  const Mytask({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(TaskConterller());
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text("My Task", style: TextStyle(color: Appcolors.white)),
        ),
        body: Container(
          margin: EdgeInsets.all(10),
          child: GetBuilder<TaskConterller>(
            builder: (controller) => HandledataRequset(
              statusRequset: controller.statusRequset,
              widget: ListView(
                children: [
                  SizedBox(height: 40),
                  Container(
                    alignment: Alignment.center,
                    margin: EdgeInsets.only(bottom: 20),
                    child: Text(
                      "Upload your task",
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        "Title :",
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      Spacer(),
                      SizedBox(
                        width: 300,
                        height: 50,
                        child: Form(
                          key: controller.formState,
                          child: TextFormField(
                            controller: controller.title,
                            validator: (val) {
                              return getvalidate(val!, 5, 15, "title");
                            },
                            cursorHeight: 27,
                            decoration: InputDecoration(
                              hintText: "write title of task here",
                              hintStyle: TextStyle(
                                fontSize: 15,
                                color: Appcolors.grey,
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 4,
                                horizontal: 4,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  color: Appcolors.primarycolor,
                                  width: 1.4,
                                ),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30),
                  Row(
                    children: [
                      Text(
                        "file :",
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      Spacer(),
                      Center(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.black12,
                          ),
                          width: 300,
                          height: 50,
                          child: Row(
                            children: [
                              Icon(Icons.upload_file, size: 45),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    controller.filename != null
                                        ? "${controller.filename}"
                                        : "uploadfile",
                                  ),
                                  controller.filename != null
                                      ? SizedBox.shrink()
                                      : Text("pdf,docx,doc"),
                                ],
                              ),
                              Spacer(),
                              PopupMenuButton(
                                itemBuilder: (context) => [
                                  PopupMenuItem(
                                    onTap: controller.uploadfiles,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Icon(Icons.upload),
                                        Text("upload"),
                                      ],
                                    ),
                                  ),
                                  PopupMenuItem(
                                    onTap: () => controller.openfile(
                                      controller.filepath!,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Icon(Icons.remove_red_eye_outlined),
                                        Text("Viwe"),
                                      ],
                                    ),
                                  ),
                                  PopupMenuItem(
                                    onTap: controller.uploadfiles,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Icon(Icons.change_circle_outlined),
                                        Text("change"),
                                      ],
                                    ),
                                  ),
                                  PopupMenuItem(
                                    onTap: () {
                                    controller.remove();
                                    },
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Icon(Icons.delete, color: Colors.red),
                                        Text(
                                          "Remove",
                                          style: TextStyle(color: Colors.red),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30),
                  Row(
                    children: [
                      Text(
                        "Subject :",
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      Spacer(),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.black12,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        alignment: Alignment.center,
                        width: 280,
                        height: 50,
                        child: DropdownButton(
                          style: TextStyle(
                            color: Appcolors.black,
                            fontSize: 22,
                          ),
                          // dropdownColor: Colors.black12,
                          value: controller.selectcourses,
                          hint: Text("chooes the course"),
                          items: controller.courses.map((item) {
                            return DropdownMenuItem(
                              value: item,
                              child: Text(item),
                            );
                          }).toList(),
                          onChanged: (value) {
                            controller.changeelect(value);
                            print("//////////////$value/////////////////////");
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 70),
                  CoustomloginButton(
                    onPressed: () {
                      controller.insetdata();
                    },
                    text: "upload",
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
