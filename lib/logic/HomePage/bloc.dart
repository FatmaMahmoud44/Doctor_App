import 'package:dio/dio.dart';
import 'package:doctor_app/logic/HomePage/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Model/Home_model.dart';
import 'events.dart';

class HomePageBloc extends Bloc<HomePageEvents , HomePageStates>{
  final Dio dio;

  HomePageBloc(this.dio):super(HomePageInitialState()){
    on<ShowDataEvent>((event , emit) async{
      emit(HomePageLoadingState());
      try{

        final token = "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL3ZjYXJlLmludGVncmF0aW9uMjUuY29tL2FwaS9hdXRoL2xvZ2luIiwiaWF0IjoxNzgyMjcxNjU3LCJleHAiOjE3ODIzNTgwNTcsIm5iZiI6MTc4MjI3MTY1NywianRpIjoidW1IbE9UcFJNNEpSQmk2bCIsInN1YiI6IjcxODYiLCJwcnYiOiIyM2JkNWM4OTQ5ZjYwMGFkYjM5ZTcwMWM0MDA4NzJkYjdhNTk3NmY3In0.6sWW-aAyNUbcFCLZI_DsTrC3lhReQi6Ado-lvIf2tew";

        final response = await dio.get("https://vcare.integration25.com/api/home/index",
            options: Options(
              headers: {
                'Authorization': 'Bearer $token',
                'Content-Type': 'application/json',
              },
            ));
        if(response.statusCode == 200){
          HomeModel home = HomeModel.fromJson(response.data);
          emit (HomePageSuccessState(home));
        }
        else{
          emit(HomePageErrorState ("an error has been occurred"));
        }
      }catch(e){
        if (e is DioException) {
          print("STATUS = ${e.response?.statusCode}");
          print("DATA = ${e.response?.data}");
        }
        print(e);
        emit(HomePageErrorState(e.toString()));

      }

    });
  }

}