class Coursemodel {
  int? coursesId;
  String? coursesName;
  String? coursesImges;
  String? coursesDetails;

  Coursemodel(
      {this.coursesId,
      this.coursesName,
      this.coursesImges,
      this.coursesDetails});

  Coursemodel.fromJson(Map<String, dynamic> json) {
    coursesId = json['courses_id'];
    coursesName = json['courses_name'];
    coursesImges = json['courses_imges'];
    coursesDetails = json['courses_details'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['courses_id'] = this.coursesId;
    data['courses_name'] = this.coursesName;
    data['courses_imges'] = this.coursesImges;
    data['courses_details'] = this.coursesDetails;
    return data;
  }
}