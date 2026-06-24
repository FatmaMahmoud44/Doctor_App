import 'package:dio/dio.dart';
import 'package:doctor_app/logic/signup/events.dart';
import 'package:doctor_app/logic/signup/states.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Model/Auth_Model.dart';

class SignUpBloc extends Bloc<SignUpEvents,SignUpStates>{
  final Dio dio;
SignUpBloc(this.dio) : super(SignUpInitialState()){
  on<SignUpButton>((event , emit) async{
    emit(SignUpLoadingState());
    try{
      final response = await dio.post('https://vcare.integration25.com/api/auth/register',data: {
      'email': event.email,
      'password': event.password,
      'phone' : event.phone,
    });
    if(response.statusCode == 200){
      AuthModel model = AuthModel.fromJson(response.data);
      emit (SignUpSuccessState(model));
    }
    else{
      emit(SignUpErrorState("an error has been occurred"));
    }


    }
    catch(e){
      emit(SignUpErrorState("something went wrong"));
    }
  });
}


}