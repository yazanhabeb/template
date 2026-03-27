 
abstract class GeneralResponseModel {
  ////Links? links;
  GeneralResponseModel.fromJson(Map<String, dynamic> json) {
   // links = links = json['links'] != null ? Links.fromJson(json['links']) : null;
  }

  const GeneralResponseModel();
}

abstract class ListModel<Model> extends GeneralResponseModel {
  List<Model>? data;

  ListModel({required this.data});

  ListModel.fromJson(Map<String, dynamic> json,
      {required Model Function(Map<String, dynamic> json) converter,
      String? customKey}) {
    if (json[customKey ?? 'data'] != null) {
      data = <Model>[];
      json[customKey ?? 'data'].forEach((v) {
        data!.add(converter(v));
      });
    }
  }
}
