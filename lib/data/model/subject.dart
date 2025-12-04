class Subjectmodel {
  int? subjectId;
  String? subjectName;
  String? subjectFile;
  String? subjectTitle;

  Subjectmodel(
      {this.subjectId, this.subjectName, this.subjectFile, this.subjectTitle});

  Subjectmodel.fromJson(Map<String, dynamic> json) {
    subjectId = json['subject_id'];
    subjectName = json['subject_name'];
    subjectFile = json['subject_file'];
    subjectTitle = json['subject_title'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['subject_id'] = this.subjectId;
    data['subject_name'] = this.subjectName;
    data['subject_file'] = this.subjectFile;
    data['subject_title'] = this.subjectTitle;
    return data;
  }
}