import 'package:dio/dio.dart';
import 'package:doctor_app/logic/book_details/events.dart';
import 'package:doctor_app/logic/book_details/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../Model/store_appointment.dart';

class StoreAppointmentBloc extends Bloc<StoreAppointmentEvents,StoreAppointmentStates>{
  final Dio dio ;
  StoreAppointmentBloc(this.dio):super(StoreAppointmentInitialState()){
    on<BookAppointment>((event,emit) async{
      print(event.doctorId);
      print(event.notes);
      emit(StoreAppointmentLoadingState());

      try{

        final token = "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL3ZjYXJlLmludGVncmF0aW9uMjUuY29tL2FwaS9hdXRoL2xvZ2luIiwiaWF0IjoxNzgzNjg0NTY5LCJleHAiOjE3ODM3NzA5NjksIm5iZiI6MTc4MzY4NDU2OSwianRpIjoiM0lUQ2ZMTTVhOEVjUkpISCIsInN1YiI6IjcxODYiLCJwcnYiOiIyM2JkNWM4OTQ5ZjYwMGFkYjM5ZTcwMWM0MDA4NzJkYjdhNTk3NmY3In0.mdM2SgYVZ0FKMiVNfrorEs2Ktwpb6OKwdgHDx7wceBM";

        print(event.startTime);
        print(event.startTime.runtimeType);
        final response = await dio.post("https://vcare.integration25.com/api/appointment/store",
            data: {
              "doctor_id": event.doctorId,
              "start_time": event.startTime,
              "notes": event.notes,
            },
            options: Options(
              headers: {
                'Authorization': 'Bearer $token',
                'Content-Type': 'application/json',
              },
            ),

        );
        print(event.startTime);
        print(event.doctorId);
        if(response.statusCode == 200 || response.statusCode == 201){
          StoreAppointmentModel storeAppointment = StoreAppointmentModel.fromJson(response.data);
          print(response.data);
          print(response.statusCode);

          emit (StoreAppointmentSuccessState(storeAppointment));
        }
        else{
          emit(StoreAppointmentErrorState ("an error has been occurred"));
        }
      }catch(e ,s){
        print(e);
        print(s);
        if (e is DioException) {
          print(e.response?.data);
        }
        emit(StoreAppointmentErrorState (e.toString()));

      }

    });

  }
}