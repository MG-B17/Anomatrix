import 'package:anomatrix/features/site_selection_camera/domain/entity/site_entity.dart';

class SiteSelectionEntity {
  final List<String> entityTypes;
  final String? entityName;
  final List<SiteEntity>? userSites;

  SiteSelectionEntity({required this.entityTypes,required this.entityName,required this.userSites});

  factory SiteSelectionEntity.formJson ({required Map<String,dynamic>json}){
    return SiteSelectionEntity(
        entityTypes:List<String>.from(json["entityTypes"]),
        entityName:json["entityName"]??"",
        userSites:SiteEntity.fromJsonList(jsonList:json["yourSites"])
    );
  }
}