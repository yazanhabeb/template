import 'general_response_model.dart';

abstract class GeneralRequestModel {
  const GeneralRequestModel();

  Map<String, dynamic> toJson();
}

abstract class GeneralRequestModelDecorator extends GeneralRequestModel {
  final GeneralRequestModel? base;

  GeneralRequestModelDecorator({this.base});
}

class PaginationParams extends GeneralRequestModel {
  int? page;

  PaginationParams({this.page});

  @override
  toJson() {
    return {"page": page ?? 1, 'size': 10};
  }
}

class PutParams extends GeneralRequestModel {
  PutParams();

  @override
  toJson() {
    return {"_method": 'PUT'};
  }
}

class MapRequestModel extends GeneralRequestModel {
  final Map<String, dynamic> data;

  const MapRequestModel(this.data);

  @override
  Map<String, dynamic> toJson() => data;
}
