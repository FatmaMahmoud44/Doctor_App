import 'package:dio/dio.dart';
import 'package:doctor_app/logic/signin/bloc.dart';
import 'package:doctor_app/sign_in.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Column(
            children: [
              SizedBox(height: 141,),
              Image.asset("assets/Group.png"),
            ],),

          Center(child: Column(mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 50,),
              SizedBox(width: 141,
                  height: 38,
                  child: Image.asset("assets/Frame 1000005357.png",)),
              SizedBox(height: 55,),
              Center(child: Image.asset("assets/Image.png")),
            ],
          )),
          Positioned(
            top: 480,
            left: 0,
            right: 0,
            child: Container(
              height: 200,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                    end: Alignment.center,
                    colors: [ Colors.white.withOpacity(0),Colors.white])
              ),
            ),
          ),
          Center(child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 555,),
                Text("Best Doctor",
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 32,
                    color: Color.fromRGBO(36, 124, 255, 1)
                  ),),
                Text("Appointment App",
                  style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 32,
                      color: Color.fromRGBO(36, 124, 255, 1)
                  ),),
                SizedBox(height: 18,),
                Text("  Manage and schedule all of your medical appointments easily  with Docdoc to get a new experience.   ",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 10.sp,
                      color:Colors.grey
                  ),),
                SizedBox(height: 32,),
                GestureDetector(
                  onTap: (){
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=> BlocProvider(
  create: (context) => SignInBloc(Dio()),
  child: SignIn(),
)));
                  },
                  child: Container(
                    height: 52,
                    width: 311,
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(36, 124, 255, 1),
                      borderRadius: BorderRadius.circular(15)
                    ),
                    child: Center(
                      child: Text("Get Started",
                        style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.w600),),
                    ),

                  ),
                )
              ],
            ),
          )),
        ],
      )
    );
  }
}
