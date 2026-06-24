import 'package:dio/dio.dart';
import 'package:doctor_app/Model/Auth_Model.dart';
import 'package:doctor_app/logic/signin/events.dart';
import 'package:doctor_app/logic/signin/states.dart';
import 'package:doctor_app/sign_in.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInBloc extends Bloc<SignInEvents,SignInStates>{
 final Dio dio;
 SignInBloc(this.dio):super(SignInInitialState()){
   on<LoginButton>((event,emit) async{
     emit(SignInLoadingState());
     try{
       final response = await dio.post('https://vcare.integration25.com/api/auth/login',data: {
         'email': event.email,
         'password': event.password,
       });
       if(response.statusCode == 200){
         AuthModel model = AuthModel.fromJson(response.data);
         emit(SignInSuccessState(model));
       }
       else{
         emit(SignInErrorState("an error has been occurred"));
       }

     }
     catch(e){
       emit(SignInErrorState(e.toString()));
     }
   });
 }
}