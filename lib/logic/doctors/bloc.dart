import 'package:dio/dio.dart';
import 'package:doctor_app/logic/doctors/events.dart';
import 'package:doctor_app/logic/doctors/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Model/doctor_model.dart';

class DoctorsBloc extends Bloc<DoctorsEvents,DoctorsStates>{
  final Dio dio;
  DoctorsBloc(this.dio):super(DoctorInitialState()){
    on<RecommendationsEvent>((event,emit) async{
      emit (DoctorLoadingState());
      try{
        final token = "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL3ZjYXJlLmludGVncmF0aW9uMjUuY29tL2FwaS9hdXRoL2xvZ2luIiwiaWF0IjoxNzgzNjg0NTY5LCJleHAiOjE3ODM3NzA5NjksIm5iZiI6MTc4MzY4NDU2OSwianRpIjoiM0lUQ2ZMTTVhOEVjUkpISCIsInN1YiI6IjcxODYiLCJwcnYiOiIyM2JkNWM4OTQ5ZjYwMGFkYjM5ZTcwMWM0MDA4NzJkYjdhNTk3NmY3In0.mdM2SgYVZ0FKMiVNfrorEs2Ktwpb6OKwdgHDx7wceBM";

        final response = await dio.get("https://vcare.integration25.com/api/doctor/index",
            options: Options(
              headers: {
                'Authorization': 'Bearer $token',
                'Content-Type': 'application/json',
              },
            )
        );
        if(response.statusCode == 200){
          DoctorsResponse doctors = DoctorsResponse.fromJson(response.data);

          emit (DoctorSuccessState(doctors));
        }
        else{
          emit(DoctorErrorState ("an error has been occurred"));
        }
      }catch(e){
        emit(DoctorErrorState ("something went wrong"));

      }

    });
  }
}