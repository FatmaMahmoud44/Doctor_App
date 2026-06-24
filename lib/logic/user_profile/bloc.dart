import 'package:dio/dio.dart';
import 'package:doctor_app/Model/user_profile_model.dart';
import 'package:doctor_app/logic/user_profile/events.dart';
import 'package:doctor_app/logic/user_profile/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserProfileBloc extends Bloc<UserProfileEvents,UserProfileStates>{
  final Dio dio;
  UserProfileBloc(this.dio):super(UserProfileInitialState()){
    on<GetUserProfileEvent>((event,emit) async{
      print("EVENT CALLED");
      emit(UserProfileLoadingState());
      try{
        final token = "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL3ZjYXJlLmludGVncmF0aW9uMjUuY29tL2FwaS9hdXRoL2xvZ2luIiwiaWF0IjoxNzgyMjcxNjU3LCJleHAiOjE3ODIzNTgwNTcsIm5iZiI6MTc4MjI3MTY1NywianRpIjoidW1IbE9UcFJNNEpSQmk2bCIsInN1YiI6IjcxODYiLCJwcnYiOiIyM2JkNWM4OTQ5ZjYwMGFkYjM5ZTcwMWM0MDA4NzJkYjdhNTk3NmY3In0.6sWW-aAyNUbcFCLZI_DsTrC3lhReQi6Ado-lvIf2tew";

        final response = await dio.get("https://vcare.integration25.com/api/user/profile",
          options: Options(
        headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
        },
        ),);
        if(response.statusCode == 200){
          print(response.data);
          UserProfileModel user = UserProfileModel.fromJson(response.data);
          emit (UserProfileSuccessState(user));
        }
        else{
          emit(UserProfileErrorState("an error has been occurred"));
        }
      }catch(e){
        print(e);
        emit(UserProfileErrorState(e.toString()));
      }
      }
    );

  }
}