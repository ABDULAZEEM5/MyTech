import 'package:get/get.dart';
import 'package:mytech/const/classes/crud.dart';

class Mybinding extends Bindings {
  @override
  void dependencies() {
    Get.put(Crud());
  }
  
}