import 'package:dio/dio.dart';
import 'package:doctor_app/forget_password/forget_password.dart';
import 'package:doctor_app/homepage.dart';
import 'package:doctor_app/logic/HomePage/bloc.dart';
import 'package:doctor_app/logic/doctors/bloc.dart';
import 'package:doctor_app/logic/signin/events.dart';
import 'package:doctor_app/logic/signin/states.dart';
import 'package:doctor_app/logic/signup/bloc.dart';
import 'package:doctor_app/logic/speciality/bloc.dart';
import 'package:doctor_app/sign_up.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

import 'logic/HomePage/events.dart';
import 'logic/signin/bloc.dart';
import 'logic/user_profile/bloc.dart';
import 'logic/user_profile/events.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  bool ischecked = false ;
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController passwordcontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocListener<SignInBloc,SignInStates>(listener: (context,state){
        if(state is SignInLoadingState){
          showDialog(context: context, builder: (_)=>Center(child: Lottie.asset("assets/animation/Trail loading.json" ,width: 150,
            height: 150,),)
          );
        }
        else if(state is SignInSuccessState ){
          Navigator.of(context).pop();
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.model.message??"Logged in Successfully",
              )));
          Navigator.pushReplacement(context,
              MaterialPageRoute(
                  builder: (_)=> MultiBlocProvider(
                      providers: [
                        //BlocProvider(create: (_)=>DoctorsBloc(Dio())),
                        //BlocProvider(create: (_)=>SpecialityBloc(Dio())),
                        BlocProvider(create: (_)=>UserProfileBloc(Dio())..add(GetUserProfileEvent())),
                        BlocProvider(create: (_)=>HomePageBloc(Dio())..add(ShowDataEvent())),
                      ],
                  child: Homepage())
              ));
        }
        else if(state is SignInErrorState){
          Navigator.of(context).pop();
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message,
                style: TextStyle(
                    color: Colors.red
                ),)
              ));
        }
      },
      child:Padding(
          padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          SizedBox(height: 85,),
          Center(
            child: SizedBox(
              height:119,
              width:312,
              child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [Text("Welcome Back",
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color:Color.fromRGBO(36, 124, 255, 1)),),
                  SizedBox(height: 8,),
                  Text("We're excited to have you back, can't wait to see what you've been up to since you last logged in.",style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color:Colors.grey),),

                ],
              ),),
          ),
          SizedBox(height: 36,),
          Container(
            height:55 ,
            width: 327,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),border: BoxBorder.all(color: Colors.black12)
            ),
            child: TextFormField(
              controller: emailcontroller,
              decoration: InputDecoration(
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(16),
                  hintText: "Email",
                  hintStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey
                  )
              ),
            ),
          ),
          SizedBox(height: 16,),
          Container(
            height:55 ,
            width: 327,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),border: BoxBorder.all(color: Colors.black12)
            ),
            child: TextFormField(
              controller: passwordcontroller,
              obscureText: true,
              decoration: InputDecoration(
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(16),
                  hintText: "Password",
                  hintStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey
                  )
              ),
            ),
          ),
          SizedBox(height: 16,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Checkbox(
                    side: BorderSide(
                        color: Colors.grey
                    ),
                    activeColor: Colors.blue,
                    checkColor: Colors.white,
                    value: ischecked, onChanged:(value){
                  setState(() {
                    ischecked = value!;
                  });
                }
                )
                ,
                Text("Remember me",
                  style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                      fontWeight: FontWeight.w400
                  ),),
                Spacer(),
                GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (_)=> ForgetPassword()));
                  },
                  child: Text("Forgot Password?",
                    style: TextStyle(
                        color: Colors.blue,
                        fontSize: 12,
                        fontWeight: FontWeight.w400
                    ),),
                ),

              ],
            ),
          ),
          SizedBox(height: 32,),
          GestureDetector(
            onTap: (){
              final email = emailcontroller.text.trim();
              final password = passwordcontroller.text.trim();
              if(email.isNotEmpty && password.isNotEmpty){
                context.read<SignInBloc>().add(LoginButton(email: email, password: password));
              }else{
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('please fill all fields')),);
              }
            },
            child: Container(
              height: 52,
              width: 311,
              decoration: BoxDecoration(
                  color: Color.fromRGBO(36, 124, 255, 1),
                  borderRadius: BorderRadius.circular(15)
              ),
              child: Center(
                child: Text("Login",
                  style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.w600),),
              ),

            ),
          ),
          SizedBox(height: 46,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(children: [
              Expanded(child: Divider(
                color: Colors.grey,
                thickness: 0.7,
              )),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("Or sign in with",style: TextStyle(color: Colors.grey),),
              ),
              Expanded(child: Divider(
                color: Colors.grey,
                thickness: 0.7,
              )),
            ],),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(mainAxisAlignment: MainAxisAlignment.center,
              spacing: 32,
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Color.fromRGBO(245, 245, 245, 1),
                  child: Image.asset("assets/Logo.png"),
                ),
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Color.fromRGBO(245, 245, 245, 1),
                  child: Image.asset("assets/Login alternative.png"),
                ),
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Color.fromRGBO(245, 245, 245, 1),
                  child: Image.asset("assets/Logo(1).png"),
                )
              ],),
          ),
          SizedBox(height: 32,),
          RichText(textAlign: TextAlign.center,
              text:TextSpan(
                  children: [
                    TextSpan(
                        text: "By logging, you agree to our",
                        style: TextStyle(
                            color: Colors.grey,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w400
                        )
                    ),
                    TextSpan(
                        text: " Terms & Conditions ",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w400
                        )
                    ),
                    TextSpan(
                        text: " and ",
                        style: TextStyle(
                            color: Colors.grey,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w400
                        )
                    ),
                    TextSpan(
                        text: "\n PrivacyPolicy.",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w400
                        )
                    ),
                  ]
              )
          ),
          SizedBox(height: 28,),
          RichText(textAlign: TextAlign.center,
              text:TextSpan(
                  children: [
                    TextSpan(
                        text: "Already have an account yet? ",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w400
                        )
                    ),
                    TextSpan(
                        text: "Sign Up",
                        style: TextStyle(
                            color: Color.fromRGBO(36, 124, 255, 1),
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w400
                        ),
                        recognizer: TapGestureRecognizer()..onTap = (){
                          Navigator.push(context, MaterialPageRoute(builder: (_)=> BlocProvider(
                            create: (context) => SignUpBloc(Dio()),
                            child: SignUp(),
                          )));
                        }
                    ),
                  ]
              )
          ),
        ],
      ),
    ), )


    );
  }
}
