abstract class SingUpState {}

class SingUpInitialState extends SingUpState{}

class LoadingSingUp extends SingUpState{}

class SingUpSuccessful extends SingUpState{
  final String message;
  SingUpSuccessful({required this.message});
}

class SingUpFail extends SingUpState{
  final String errorMessage;

  SingUpFail({required this.errorMessage});
}
