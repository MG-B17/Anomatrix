import 'package:equatable/equatable.dart';

class UserDataEntity extends Equatable{

  final String? image;
  final String? role ;
  final String? name;
  final String? email ;
  final String? phoneNumber;
  final String? company ;
  final String? location ;

  const UserDataEntity({
    required this.image,
    required this.role,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.company,
    required this.location
});

  factory UserDataEntity.formJson({required Map<String,dynamic>json}){
    return UserDataEntity(
        image:json["imageUrl"],
        role:json["role"],
        name:json["name"],
        email:json["email"],
        phoneNumber:json["phoneNumber"],
        company:json["company"],
        location:json["location"]
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "imageUrl": image,
      "role": role,
      "name": name,
      "email": email,
      "phoneNumber": phoneNumber,
      "company": company,
      "location": location,
    };
  }

  @override
  List<Object?> get props => [image, role, name, email, phoneNumber, company, location];
}