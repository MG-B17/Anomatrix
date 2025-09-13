class SiteEntity {
  final String name;
  final int numberOfCameras;

  SiteEntity({required this.name,required this.numberOfCameras});

  factory SiteEntity.fromJson({required Map<String, dynamic> json}) {
    return SiteEntity(
      name: json['name'] ,
      numberOfCameras: json['numberOfCameraes'],
    );
  }

 static List<SiteEntity> fromJsonList({required List<dynamic> jsonList}) {
    return jsonList.map((jsons) => SiteEntity.fromJson(json:jsons)).toList();
  }
}