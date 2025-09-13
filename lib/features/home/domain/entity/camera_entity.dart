class LiveCameraEntity {
  final int id ;
  final String url ;

  LiveCameraEntity({required this.id,required this.url});

  factory LiveCameraEntity.formJson({required Map<String,dynamic> json}){
    return LiveCameraEntity(id:json["id"] , url:json["url"]);
  }

  static List<LiveCameraEntity> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => LiveCameraEntity.formJson(json: json)).toList();
  }
}