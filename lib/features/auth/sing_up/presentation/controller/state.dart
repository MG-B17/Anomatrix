abstract class SingUpState {}

class SingUpInitialState extends SingUpState{}

class LoadingSingUp extends SingUpState{}

class SingUpSuccessful extends SingUpState{}

class SingUpFail extends SingUpState{
  final String errorMessage;

  SingUpFail({required this.errorMessage});
}
