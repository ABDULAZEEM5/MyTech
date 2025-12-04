import 'package:mytech/const/classes/crud.dart';
import 'package:mytech/linkurl.dart';

class Taskdata {
  Crud crud;
  Taskdata(this.crud);
  insertdata(Map data) async {
    var respons = await crud.postdata(Applinkurl.task, data);
    return respons.fold((l) => l, (r) => r);
  }
}
