import 'package:dio/dio.dart';
import 'package:doctor_app/homepage.dart';
import 'package:doctor_app/profile/profile.dart';
import 'package:doctor_app/widgets/my_appoinment_widgets/cancelled.dart';
import 'package:doctor_app/widgets/my_appoinment_widgets/completed.dart';
import 'package:doctor_app/widgets/my_appoinment_widgets/upComing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:intl/intl.dart';
import '../Search/search.dart';
import '../inbox/inbox.dart';
import '../logic/HomePage/bloc.dart';
import '../logic/HomePage/events.dart';
import '../logic/My_Appoinment/bloc.dart';
import '../logic/My_Appoinment/states.dart';
import '../logic/doctors/bloc.dart';
import '../logic/doctors/events.dart';
import '../logic/user_profile/bloc.dart';
import '../logic/user_profile/events.dart';

class MyAppointment extends StatefulWidget {
  const MyAppointment({super.key});

  @override
  State<MyAppointment> createState() => _MyAppointmentState();
}

class _MyAppointmentState extends State<MyAppointment> {
  int currentIndex = 0;
  int selectedTap = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(onTap: (){
          Navigator.pop(context);
        },
            child: Image.asset("assets/Button.png")),
        centerTitle: true,
        title: Text("My Appointment",
          style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 18
          ),),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal:8),
            child: GestureDetector(onTap: (){
            },
                child: Image.asset("assets/search_.png",)),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: BlocBuilder<MyAppointmentBloc,MyAppointmentsStates>(
  builder: (context, state) {
    if(state is MyAppointmentsLoadingState){
      return Center(child: Lottie.asset("assets/animation/Trail loading.json" ,width: 150,
        height: 150,),);
    }
    if(state is MyAppointmentsSuccessState){

      return Column(
        children: [
          SizedBox(height: 34,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(onTap: (){
                  setState(() {
                    selectedTap=0;
                  });
                  //AboutDetails();
                },
                  child: Column(
                    children: [
                      Text("Upcoming",
                        style:TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: selectedTap ==0? Colors.blue:Colors.grey
                        ) ,),
                      SizedBox(height: 8),
                      Container(
                        height: 2,
                        width: 114.5,
                        color: selectedTap == 0
                            ? Colors.blue
                            : Colors.black12,
                      ),
                    ],
                  ),
                ),
                GestureDetector(onTap: (){
                  setState(() {
                    selectedTap=1;
                  });
                },
                  child: Column(
                    children: [
                      Text("Completed",
                        style:TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: selectedTap ==1? Colors.blue:Colors.grey
                        ) ,),
                      SizedBox(height: 8),
                      Container(
                        height: 2,
                        width: 114.5,
                        color: selectedTap == 1
                            ? Colors.blue
                            : Colors.black12,
                      ),
                    ],
                  ),
                ),
                GestureDetector(onTap: (){
                  setState(() {
                    selectedTap=2;
                  });
                },
                  child: Column(
                    children: [
                      Text("Cancelled",
                        style:TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: selectedTap ==2? Colors.blue:Colors.grey
                        ) ,),
                      SizedBox(height: 8),
                      Container(
                        height: 2,
                        width: 114.5,
                        color: selectedTap == 2
                            ? Colors.blue
                            : Colors.black12,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if(selectedTap ==0)
            Upcoming(data: state.appointments),
          if(selectedTap ==1)
            Completed(data:state.appointments ),
          if(selectedTap ==2)
            Cancelled(data: state.appointments),


        ],
      );
    }
    if(state is MyAppointmentsErrorState){
      return Center(
        child: Text(state.message,
          style: TextStyle(
              color: Colors.red
          ),),
      );
    }
    return Center(child: Lottie.asset("assets/animation/Trail loading.json" ,width: 150,
      height: 150,),);
  },
),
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
    BlocProvider(create: (context) => HomePageBloc(Dio())..add(ShowDataEvent()),),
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

                  },child: Image.asset("assets/calendar-active.png", width: 24,)),
                  GestureDetector(onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (_)=> BlocProvider(
                      create: (context) => UserProfileBloc(Dio())..add(GetUserProfileEvent()),
                      child: Profile(),
                    )));
                  },child: Image.asset("assets/Group 637.png", width: 24)),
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
}


