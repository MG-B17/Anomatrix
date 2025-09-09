abstract class Failure {
  final String errorMessage;
  Failure({required this.errorMessage});
}

class ServerFailure extends Failure{
  ServerFailure({required super.errorMessage});
}

class NetworkFailure extends Failure{
  NetworkFailure({required super.errorMessage});
}

class LoginFailure extends Failure{
  LoginFailure({required super.errorMessage});
}

class SingUpFailure extends Failure{
  SingUpFailure({required super.errorMessage});
}

