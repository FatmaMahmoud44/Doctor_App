import '../../Model/Auth_Model.dart';

abstract class SignInStates{}

class SignInInitialState extends SignInStates{}

class SignInLoadingState extends SignInStates{}

class SignInSuccessState extends SignInStates{
  final AuthModel model;

  SignInSuccessState(this.model);
}

class SignInErrorState extends SignInStates{
  final String message;

  SignInErrorState(this.message);

}