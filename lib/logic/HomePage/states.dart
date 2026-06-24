import '../../Model/Home_model.dart';

abstract class HomePageStates{}

class HomePageInitialState extends HomePageStates{}

class HomePageLoadingState extends HomePageStates{}

class HomePageSuccessState extends HomePageStates{
  final HomeModel home;

  HomePageSuccessState(this.home);
}

class HomePageErrorState extends HomePageStates{
  final String message;

  HomePageErrorState(this.message);


}