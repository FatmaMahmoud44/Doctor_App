import 'package:dio/dio.dart';
import 'package:doctor_app/logic/My_Appoinment/events.dart';
import 'package:doctor_app/logic/My_Appoinment/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Model/Appoinments_model.dart';

class MyAppointmentBloc extends Bloc<MyAppointmentsEvents,MyAppointmentsStates>{
  final Dio dio;
  MyAppointmentBloc(this.dio):super(MyAppointmentsInitialState()){
    on<Appointment>((event,emit) async{
      emit(MyAppointmentsLoadingState());
      try{
        final token = "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL3ZjYXJlLmludGVncmF0aW9uMjUuY29tL2FwaS9hdXRoL2xvZ2luIiwiaWF0IjoxNzgzNjg0NTY5LCJleHAiOjE3ODM3NzA5NjksIm5iZiI6MTc4MzY4NDU2OSwianRpIjoiM0lUQ2ZMTTVhOEVjUkpISCIsInN1YiI6IjcxODYiLCJwcnYiOiIyM2JkNWM4OTQ5ZjYwMGFkYjM5ZTcwMWM0MDA4NzJkYjdhNTk3NmY3In0.mdM2SgYVZ0FKMiVNfrorEs2Ktwpb6OKwdgHDx7wceBM";

        final response = await dio.get("https://vcare.integration25.com/api/appointment/index",
            options: Options(
              headers: {
                'Authorization': 'Bearer $token',
                'Content-Type': 'application/json',
              },
            ));
        if(response.statusCode == 200){
          final List data = response.data['data'];

          final appointments = data
              .map((e) => AppointmentModel.fromJson(e))
              .toList();

          emit(MyAppointmentsSuccessState(appointments));
        }
        else{
          emit(MyAppointmentsErrorState ("an error has been occurred"));
        }

      }catch(e){
        emit(MyAppointmentsErrorState (e.toString()));
      }

    });

  }
}