import 'package:dio/dio.dart';
import 'package:doctor_app/sign_up.dart';
import 'package:doctor_app/splash.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'logic/HomePage/bloc.dart';
import 'logic/My_Appoinment/bloc.dart';
import 'logic/book_details/bloc.dart';
import 'logic/doctors/bloc.dart';
import 'logic/signin/bloc.dart';
import 'logic/signup/bloc.dart';
import 'logic/speciality/bloc.dart';
import 'logic/user_profile/bloc.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375,812),
      builder: (context,child){
        return MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) => SignInBloc(Dio()),
            ),
            BlocProvider(
              create: (_) => SignUpBloc(Dio()),
            ),
            BlocProvider(
              create: (_) => UserProfileBloc(Dio()),
            ),
            BlocProvider(
              create: (_) => SpecialityBloc(Dio()),
            ),
            BlocProvider(
              create: (_) => MyAppointmentBloc(Dio()),
            ),
            BlocProvider(
              create: (_) => HomePageBloc(Dio()),
            ),
            BlocProvider(
              create: (_) => DoctorsBloc(Dio()),
            ),
            BlocProvider(
              create: (_) => StoreAppointmentBloc(Dio()),
            ),
          ],
          child: MaterialApp(
              debugShowCheckedModeBanner: false,
              home:const SplashScreen(),
          ),
        );
      },
    );
  }
}

