import 'package:dio/dio.dart';
import 'package:doctor_app/logic/My_Appoinment/events.dart';
import 'package:doctor_app/profile/medical_record.dart';
import 'package:doctor_app/profile/payment.dart';
import 'package:doctor_app/profile/personal_information.dart';
import 'package:doctor_app/profile/setting.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

import '../My_Appoiment/my_appoiment.dart';
import '../Search/search.dart';
import '../homepage.dart';
import '../inbox/inbox.dart';
import '../logic/HomePage/bloc.dart';
import '../logic/HomePage/events.dart';
import '../logic/My_Appoinment/bloc.dart';
import '../logic/doctors/bloc.dart';
import '../logic/doctors/events.dart';
import '../logic/user_profile/bloc.dart';
import '../logic/user_profile/events.dart';
import '../logic/user_profile/states.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(36, 124, 255, 1),
        leading:GestureDetector(
          onTap: (){
            Navigator.pop(context);
          },
            child: Icon(Icons.arrow_back_ios,color: Colors.white,)),
        centerTitle: true,
        title: Text("Profile",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600
          ),),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GestureDetector(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (_)=>Setting()));
              },
                child: Icon(Icons.settings_outlined,color: Colors.white,size: 25,)),
          )
        ],
      ),
      body: BlocBuilder<UserProfileBloc, UserProfileStates>(
         builder: (context, state){

           if(state is UserProfileLoadingState){
           return Center(child: Lottie.asset("assets/animation/Trail loading.json" ,width: 150,
        height: 150,),);
    }
           else if(state is UserProfileSuccessState){
             final user = state.user.data![0];
      return Stack(
        children: [
          Container(
            color:Color.fromRGBO(36, 124, 255, 1) ,
          ),
          Positioned(
            bottom: 0,
            right: 0,
            left: 0,
            child: Container(
              height:530 ,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                      top: Radius.circular(30))
              ),
            ),
          ),
          Positioned(
              top: 60,
              left: 129,
              right: 128,
              child: Image.asset("assets/profile.png")),
          //SizedBox(height: 140,),
          Positioned(
            top: 155,
            left: 230,
            child: CircleAvatar(
                backgroundColor: Color.fromRGBO(255, 255, 255, 1),
                radius: 18,
                child: Icon(Icons.mode_edit_outline_outlined,color: Colors.blue,)),
          ),
          Positioned(
            top: 180,
            // left: 100,
            // right: 100,
            child: SizedBox(
              width: 400,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height:15 ,),
                  Text(user.name!,
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.w600
                    ),),
                  SizedBox(height: 8,),
                  Text(user.email!,
                    style: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                        fontWeight: FontWeight.w400
                    ),),
                  SizedBox(height: 24,),
                  Container(
                    width: 327,
                    height: 59,
                    decoration: BoxDecoration(
                        color: Color.fromRGBO(248, 248, 248, 1),
                        borderRadius: BorderRadius.circular(20)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(9),
                      child: Row(
                        spacing: 35,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (_)=>BlocProvider(
  create: (context) => MyAppointmentBloc(Dio())..add(Appointment()),
  child: MyAppointment(),
))) ;
                            },
                            child: Text("My Appointment",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400
                              ),),
                          ),
                          VerticalDivider(
                            color: Colors.grey,
                            thickness: 1,
                          ),
                          GestureDetector(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (_)=>MedicalRecord())) ;
                            },
                            child: Text("Medical records",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400
                              ),),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height:25 ,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        GestureDetector(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (_)=>BlocProvider.value(
  value: context.read<UserProfileBloc>(),
  child: PersonalInformation(),
)));
                            },
                            child: buildOption("assets/personal_information.png", "Personal Information")),
                        SizedBox(height: 10,),
                        Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
                        GestureDetector(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (_)=>MedicalRecord()));
                            },
                            child: buildOption("assets/mytest.png", "My Test & Diagnostic")),
                        SizedBox(height: 10,),
                        Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
                        GestureDetector(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (_)=>Payment_()));
                            },
                            child: buildOption("assets/payment.png", "Payment")),
                        SizedBox(height: 10,),
                        Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),


                      ],
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ) ;

    }
           else if(state is UserProfileErrorState){
      //Navigator.of(context).pop();
      return  Center(
        child: Text(state.message,
              style: TextStyle(
                  color: Colors.red
              ),),
      );
    }
           else{
             return Center(child: Lottie.asset("assets/animation/Trail loading.json" ,width: 150,
               height: 150,),);
    }
           },
      ),



      bottomNavigationBar: SizedBox(
        height: 90,
        child: Stack(
            clipBehavior: Clip.none,
            children: [Container(
              height: 80,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    color: Colors.black12,
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(onTap: (){
                    setState(() {
                      currentIndex=0;
                    });
                    Navigator.push(context, MaterialPageRoute(builder: (_)=> MultiBlocProvider(
  providers: [
    BlocProvider(
                      create: (context) => HomePageBloc(Dio())..add(ShowDataEvent()),
),
    BlocProvider(create: (_)=>UserProfileBloc(Dio())..add(GetUserProfileEvent())),
  ],
  child: Homepage(),
)));
                  },child: Image.asset("assets/home.png", width: 24,)),
                  GestureDetector(onTap: (){
                    setState(() {
                      currentIndex=1;
                    });
                    Navigator.push(context, MaterialPageRoute(builder: (_)=>Inbox()));
                  },child: Image.asset("assets/message-text.png", width: 24,)),
                  SizedBox(width: 72,),
                  GestureDetector(onTap: (){
                    setState(() {
                      currentIndex=2;
                      Navigator.push(context, MaterialPageRoute(builder: (_)=>BlocProvider(
  create: (context) => MyAppointmentBloc(Dio())..add(Appointment()),
  child: MyAppointment(),
)));
                    });
                  },child: Image.asset(currentIndex==2? "assets/calendar-active.png":"assets/calendar-2.png", width: 24,)),
                  GestureDetector(
                      child: Opacity( opacity: 0.7,child: Image.asset("assets/Group 637.png", width: 24,))),
                ],
              ),
            ),
              Positioned(
                  top: -20,
                  left: 0,
                  right: 0,
                  child: Center(child: GestureDetector(
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => BlocProvider(
                                create: (context) => DoctorsBloc(Dio())..add(RecommendationsEvent()),
                                child: Search(),
                              )),
                        );
                      },
                      child: Container(height: 72,width: 72,decoration: BoxDecoration(borderRadius: BorderRadius.circular(30),color: Colors.blue,),child: Image.asset("assets/search-normal.png", width: 24))))),
            ]
        ),
      ),
    );
  }
  Widget buildOption (String image,String title){
    return Row(
      children: [
        Image.asset(image , scale: 0.9,),
        SizedBox(width: 9.5,),
        Text(title,
          style: TextStyle(
              color: Colors.black,
              fontSize: 14,
              fontWeight: FontWeight.w400
          ),),
      ],
    );

  }
}
