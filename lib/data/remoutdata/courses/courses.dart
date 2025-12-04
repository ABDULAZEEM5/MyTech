
import 'package:mytech/const/classes/crud.dart';
import 'package:mytech/linkurl.dart';

class CoursesDats {
  Crud crud;
  CoursesDats(this.crud);
  getdata(Map data) async {
    var respons = await crud.postdata(Applinkurl.courses, data);
    return respons.fold((l) => l, (r) => r);
  }
}
