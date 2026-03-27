 
import 'package:app_name/core/models/core_models/general_request_model.dart';

class NotificationsParams extends GeneralRequestModelDecorator {
  String? type;

  NotificationsParams({this.type, super.base});

  NotificationsParams.fromJson(Map<String, dynamic> json) {
    type = json['type'];
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['type'] = type;
    return data..addAll(super.base?.toJson() ?? {});
  }
}
