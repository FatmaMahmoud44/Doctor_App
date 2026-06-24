import 'package:doctor_app/logic/user_profile/bloc.dart';
import 'package:doctor_app/logic/user_profile/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:lottie/lottie.dart';

import '../forget_password/code_verification.dart';
import '../logic/user_profile/states.dart';

class PersonalInformation extends StatefulWidget {
  const PersonalInformation({super.key});

  @override
  State<PersonalInformation> createState() => _PersonalInformationState();
}

class _PersonalInformationState extends State<PersonalInformation> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserProfileBloc, UserProfileStates>(
  builder: (context, state) {
    if(state is UserProfileLoadingState){
      return Center(child: Lottie.asset("assets/animation/Trail loading.json" ,width: 150,
        height: 150,),);
    }
    else if(state is UserProfileSuccessState){
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          leading: GestureDetector(onTap: (){
            Navigator.pop(context);
          },
              child: Image.asset("assets/Button.png")),
          centerTitle: true,
          title: Text("Personal information",
            style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
                fontSize: 18
            ),),
        ),
        body:  Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            children: [
              SizedBox(height: 48,),
              CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 80,
                  child:Stack(
                      children:[Image.asset("assets/profile.png",fit: BoxFit.cover,),
                        Positioned(bottom: 3,right: 0,
                            child: CircleAvatar(
                                radius: 15,
                                backgroundColor: Color.fromRGBO(248, 248, 248, 1),
                                child: Icon(Icons.mode_edit_outline_outlined,color: Colors.blue,size: 20,))),

                      ] )
              ),
              SizedBox(height:51 ,),
              Container(
                height:55 ,
                width: 345,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),border: BoxBorder.all(color: Colors.black12)
                ),
                child: TextFormField(
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(16),
                      hintText: state.user.data![0].name!,
                      hintStyle: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.black
                      )
                  ),
                ),
              ),
              SizedBox(height: 16,),
              Container(
                height:55 ,
                width: 345,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),border: BoxBorder.all(color: Colors.black12)
                ),
                child: TextFormField(
                  obscureText: true,
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(16),
                      hintText: state.user.data![0].email!,
                      hintStyle: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.black
                      )
                  ),
                ),
              ),
              SizedBox(height: 16,),
              Container(
                height:55 ,
                width: 345,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),border: BoxBorder.all(color: Colors.black12)
                ),
                child: TextFormField(
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(16),
                      hintText: "Birthday",
                      hintStyle: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.black
                      )
                  ),
                ),
              ),
              SizedBox(height: 16,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: IntlPhoneField(
                  dropdownTextStyle:TextStyle(color: Colors.grey),
                  decoration: InputDecoration(
                    labelText: state.user.data![0].phone!,
                    labelStyle: TextStyle(color: Colors.black),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.black12,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Colors.black12,
                        width: 2,
                      ),
                    ),
                  ),
                  initialCountryCode: 'EG',
                  onChanged:(phone){},
                ),
              ),
              SizedBox(height: 24,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text("When you set up your personal information settings, you should take care to provide accurate information.",
                  style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey
                  ),),
              ),




              Spacer(),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: GestureDetector(
                  onTap: (){
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=> CodeVerification()));
                  },
                  child: Container(
                    height: 52,
                    width: 327,
                    decoration: BoxDecoration(
                        color: Color.fromRGBO(36, 124, 255, 1),
                        borderRadius: BorderRadius.circular(15)
                    ),
                    child: Center(
                      child: Text("Save",
                        style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.w600),),
                    ),

                  ),
                ),
              ),

            ],
          ),
        ),

      );
    }
    else if(state is UserProfileErrorState){
      return  Center(
        child: Text(state.message,
          style: TextStyle(
              color: Colors.red
          ),),
      );
    }
    else{
      return SizedBox();
    }

  },
);
  }
}
