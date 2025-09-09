abstract class LoginStates {}

class LoginInitialState extends LoginStates{}

class LoadingLogin extends LoginStates{}

class LoginSuccessful extends LoginStates{}

class LoginFail extends LoginStates{
  final String errorMessage;
  LoginFail({required this.errorMessage});
}