class StatusCameraModel {
  final int id ;
  final String name;
  final bool enabled;

  StatusCameraModel({required this.id,required this.name,required this.enabled});

  factory StatusCameraModel.formJson({required Map<String,dynamic>json}){
    return StatusCameraModel(
        id:json["id"],
        name:json["userName"],
        enabled:json["enabled"]
    );
  }

  static List<StatusCameraModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => StatusCameraModel.formJson(json: json)).toList();
  }
}