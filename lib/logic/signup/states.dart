import '../../Model/Auth_Model.dart';

abstract class SignUpStates{}

class SignUpInitialState extends SignUpStates{}

class SignUpLoadingState extends SignUpStates{}

class SignUpSuccessState extends SignUpStates{
  final AuthModel model;

  SignUpSuccessState(this.model);
}

class SignUpErrorState extends SignUpStates{
  final String message;

  SignUpErrorState(this.message);

}