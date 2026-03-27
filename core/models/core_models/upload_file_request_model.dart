 import 'package:app_name/core/helper/core.dart';

import 'general_request_model.dart';

class UploadFileRequestModel extends GeneralRequestModel {
  final String path;

  UploadFileRequestModel({required this.path});

  @override
  Map<String, dynamic> toJson() {
    return {
      //'file': Utils.toMultiPartFile(path),
    };
  }
}
