import 'general_response_model.dart';

class UploadMediaResponseModel extends GeneralResponseModel {
  String? id;

  UploadMediaResponseModel({this.id});

  UploadMediaResponseModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null && json['data'] is Map) {
      id = json['data']['id'];
    } else {
      id = json['id'];
    }
  }
}
