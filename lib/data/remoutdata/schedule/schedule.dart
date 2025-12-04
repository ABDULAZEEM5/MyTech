
import 'package:mytech/const/classes/crud.dart';
import 'package:mytech/linkurl.dart';

class ScheduleData {
  Crud crud;
  ScheduleData(this.crud);
  getdata(Map data) async {
    var respons = await crud.postdata(Applinkurl.schedule, data);
    return respons.fold((l) => l, (r) => r);
  }
}
