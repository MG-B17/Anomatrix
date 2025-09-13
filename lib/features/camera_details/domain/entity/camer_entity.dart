import 'dart:convert';

class CameraEntity {

  final int id ;
  final String? hlsPublicUrl;
  final String type;
  final String cameraLocation;
  final String status ;

  CameraEntity({required this.id,required this.type,required this.cameraLocation,required this.hlsPublicUrl,required this.status});

  factory CameraEntity.formJson ({required Map<String,dynamic> json}){
    return CameraEntity(
        id:json["id"],
        type:json["type"] ,
        cameraLocation:json["cameraLocation"] ,
        hlsPublicUrl:json["hlsPublicUrl"] ??"",
        status: json["status"]
    );
  }
}