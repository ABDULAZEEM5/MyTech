class ScheduleModel {
  int? scheduleId;
  String? scheduleName;
  String? scheduleFilename;

  ScheduleModel({this.scheduleId, this.scheduleName, this.scheduleFilename});

  ScheduleModel.fromJson(Map<String, dynamic> json) {
    scheduleId = json['schedule_id'];
    scheduleName = json['schedule_name'];
    scheduleFilename = json['schedule_filename'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['schedule_id'] = this.scheduleId;
    data['schedule_name'] = this.scheduleName;
    data['schedule_filename'] = this.scheduleFilename;
    return data;
  }
}