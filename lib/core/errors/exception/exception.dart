class ServerException implements Exception{}

class NetworkException implements Exception{}

class  LoginException implements Exception{
  final String error ;
  LoginException({required this.error});
}

class SingUpException implements Exception{
 final  String error;

  SingUpException({required this.error});
}
