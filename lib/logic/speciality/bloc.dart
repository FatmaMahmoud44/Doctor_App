import 'package:dio/dio.dart';
import 'package:doctor_app/logic/speciality/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Model/specialization_model.dart';
import 'events.dart';

class SpecialityBloc extends Bloc<SpecialitiesEvents,SpecialitiesStates>{
  final Dio dio;
  SpecialityBloc(this.dio):super(SpecialityInitialState()){
    on<SpecialityEvent>((event,emit) async{
      emit(SpecialityLoadingState());
      try{
        final token = "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL3ZjYXJlLmludGVncmF0aW9uMjUuY29tL2FwaS9hdXRoL2xvZ2luIiwiaWF0IjoxNzgzNjg0NTY5LCJleHAiOjE3ODM3NzA5NjksIm5iZiI6MTc4MzY4NDU2OSwianRpIjoiM0lUQ2ZMTTVhOEVjUkpISCIsInN1YiI6IjcxODYiLCJwcnYiOiIyM2JkNWM4OTQ5ZjYwMGFkYjM5ZTcwMWM0MDA4NzJkYjdhNTk3NmY3In0.mdM2SgYVZ0FKMiVNfrorEs2Ktwpb6OKwdgHDx7wceBM";

        final response = await dio.get("https://vcare.integration25.com/api/specialization/index",
            options: Options(
              headers: {
                'Authorization': 'Bearer $token',
                'Content-Type': 'application/json',
              },
            )
        );
        if(response.statusCode == 200){
          SpecializationsResponse speciality= SpecializationsResponse.fromJson(response.data);
          emit (SpecialitySuccessState(speciality));
        }
        else{
          emit(SpecialityErrorState ("an error has been occurred"));
        }
      }catch(e){
        emit(SpecialityErrorState ("something went wrong"));

      }
    });
  }
}