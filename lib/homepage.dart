
import 'package:dio/dio.dart';
import 'package:doctor_app/My_Appoiment/my_appoiment.dart';
import 'package:doctor_app/Search/search.dart';
import 'package:doctor_app/doctor_speciality.dart';
import 'package:doctor_app/inbox/inbox.dart';
import 'package:doctor_app/logic/HomePage/states.dart';
import 'package:doctor_app/logic/My_Appoinment/events.dart';
import 'package:doctor_app/logic/doctors/bloc.dart';

import 'package:doctor_app/logic/user_profile/events.dart';
import 'package:doctor_app/map.dart';
import 'package:doctor_app/notifications.dart';
import 'package:doctor_app/profile/profile.dart';
import 'package:doctor_app/recommendation_doctor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'doctor_details.dart';
import 'logic/HomePage/bloc.dart';
import 'logic/My_Appoinment/bloc.dart';
import 'logic/doctors/events.dart';
import 'logic/speciality/bloc.dart';
import 'logic/speciality/events.dart';
import 'logic/user_profile/bloc.dart';
import 'logic/user_profile/states.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int currentIndex = 0;
  List<String> photos=[
    "assets/Man Doctor Europe 1.png",
    "assets/Frame.png",
    "assets/Iamge.png",
    "assets/Kidneys 1.png",
    "assets/Frame(1).png",
    "assets/Frame(2).png",
    "assets/Frame(3).png",
    "assets/Frame(4).png",
    "assets/Frame(5).png",
    "assets/Brain 1.png",
    "assets/Frame(6).png",
    "assets/Frame(7).png"
  ];
  final List<Map<String,String>> doc =[
    {
      "image":"assets/d1.png",
      "rate":"4.8 (4,279 reviews)"
    },
    {

      "image":"assets/d2.png",
      "rate":"4.8 (4,279 reviews)"
    },
    {

      "image":"assets/d3.png",
      "rate":"4.8 (4,279 reviews)"
    },
    {

      "image":"assets/d4.png",
      "rate":"4.8 (4,279 reviews)"
    },
    {

      "image":"assets/d4.png",
      "rate":"4.8 (4,279 reviews)"
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: BlocBuilder<UserProfileBloc, UserProfileStates>(
  builder: (context, state) {
    
    if(state is UserProfileLoadingState){
      return CircularProgressIndicator(color: Colors.blue,);
    }
    if(state is UserProfileSuccessState){
      final user = state.user.data!.first;
      return RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: "Hi, ${user.name} ! \n",
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            TextSpan(
              text: "How Are You Today ? ",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      );
    }
    return CircularProgressIndicator(color: Colors.blue,);

  },
),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => Notifications()),
                );
              },
              child: CircleAvatar(
                backgroundColor: Color.fromRGBO(245, 245, 245, 1),
                maxRadius: 30,
                child: Stack(
                  children: [
                    Image.asset("assets/Alert.png"),
                    Positioned(
                      right: 2,
                      top: 1,
                      child: CircleAvatar(
                        maxRadius: 4,
                        backgroundColor: Colors.red,
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),

      body: BlocBuilder<HomePageBloc, HomePageStates>(
  builder: (context, state) {
    if(state is HomePageLoadingState){
      return Center(child: Lottie.asset("assets/animation/Trail loading.json" ,width: 150,
        height: 150,),);
    }
    if (state is HomePageSuccessState){
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Center(
                child: GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (_)=> FindNearby()));
                  },
                  child: SizedBox(
                    height: 197,
                    width: 343,
                    child: Image.asset("assets/Banner.png"),
                  ),
                ),
              ),

              SizedBox(height: 24),

              // Title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Text(
                      "Doctor Speciality",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => BlocProvider(
  create: (context) => SpecialityBloc(Dio())..add(SpecialityEvent()),
  child: DoctorSpeciality(),
)),
                        );
                      },
                      child: Text(
                        "See All",
                        style: TextStyle(color: Colors.blue),
                      ),
                    )
                  ],
                ),
              ),

              SizedBox(height: 16),


              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(
                    4,
                        (index) => Column(
                      children: [
                        CircleAvatar(
                          maxRadius: 30,
                          backgroundColor: Color(0xffF4F8FF),
                          child: Image.asset(photos[index]),
                        ),
                        SizedBox(height: 8),
                        Text(state.home.data![index].name!,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,

                        ),),
                      ],
                    ),
                  ),
                ),
              ),

              SizedBox(height: 23),

              // Doctors Title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Text(
                      "Recommendation Doctor",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => BlocProvider(
  create: (context) => DoctorsBloc(Dio())..add(RecommendationsEvent()),
  child: RecommendationDoctor(),
)),
                        );
                      },
                      child: Text(
                        "See All",
                        style: TextStyle(color: Colors.blue),
                      ),
                    )
                  ],
                ),
              ),

              SizedBox(height: 15),

              ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: 3,
                itemBuilder: (context, index) {

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => DoctorDetails(doctor:state.home.data![index].doctors![index],)),
                      );
                    },
                    child: SizedBox(
                      height: 126,
                      width: 343,
                      child: Row(
                        children: [
                          SizedBox(
                            height: 110,
                            width: 110,
                            child: Image.asset(doc[index]["image"]!),
                          ),
                          SizedBox(width: 16),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                state.home.data![index].doctors![index].name,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                "${state.home.data![index].doctors![index].specialization.name} | ${state.home.data![index].doctors![index].description}",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                              SizedBox(height: 12),
                              Row(
                                children: [
                                  Icon(Icons.star, color: Colors.amber),
                                  Text("4.8",
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,

                                    ),),
                                  SizedBox(width: 4),
                                  Text("(4,279 reviews)",
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,

                                    ),

                                  ),
                                ],
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      );
    }
    if(state is HomePageErrorState){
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

