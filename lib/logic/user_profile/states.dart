import 'package:doctor_app/Model/user_profile_model.dart';

abstract class UserProfileStates{}

class UserProfileInitialState extends UserProfileStates{}

class UserProfileLoadingState extends UserProfileStates{}

class UserProfileSuccessState extends UserProfileStates{
  final UserProfileModel user;

  UserProfileSuccessState(this.user);
}

class UserProfileErrorState extends UserProfileStates{
  final String message;

  UserProfileErrorState(this.message);
}