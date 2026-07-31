import 'package:dio/dio.dart';
import 'package:doctor_app/My_Appoiment/my_appoiment.dart';
import 'package:doctor_app/inbox/conversation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Search/search.dart';
import '../homepage.dart';
import '../logic/HomePage/bloc.dart';
import '../logic/HomePage/events.dart';
import '../logic/My_Appoinment/bloc.dart';
import '../logic/My_Appoinment/events.dart';
import '../logic/doctors/bloc.dart';
import '../logic/doctors/events.dart';
import '../logic/user_profile/bloc.dart';
import '../logic/user_profile/events.dart';
import '../profile/profile.dart';

class Inbox extends StatefulWidget {
  const Inbox({super.key});

  @override
  State<Inbox> createState() => _InboxState();
}

class _InboxState extends State<Inbox> {
  final List<Map<String,String>> doctors =[
    {
      "title":"Dr. Randy Wigham",
      "subtitle":"General | RSUD Gatot Subroto",
      "image":"assets/d1.png",
      "message":"Fine, I'll do a check. Does the patient have a history of certain diseases?"
    },
    {
      "title":"Dr. Jack Sulivan",
      "subtitle":"General | RSUD Gatot Subroto",
      "image":"assets/d2.png",
      "message":"Fine, I'll do a check. Does the patient have a history of certain diseases?"
    },
    {
      "title":"Dr. Randy Wigham",
      "subtitle":"General | RSUD Gatot Subroto",
      "image":"assets/d3.png",
      "message":"Fine, I'll do a check. Does the patient have a history of certain diseases?"
    },
    {
      "title":"Dr. Randy Wigham",
      "subtitle":"General | RSUD Gatot Subroto",
      "image":"assets/d4.png",
      "message":"Fine, I'll do a check. Does the patient have a history of certain diseases?"
    },
    {
      "title":"Dr. Randy Wigham",
      "subtitle":"General | RSUD Gatot Subroto",
      "image":"assets/d4.png",
      "message":"Fine, I'll do a check. Does the patient have a history of certain diseases?"
    },
    {
      "title":"Dr. Randy Wigham",
      "subtitle":"General | RSUD Gatot Subroto",
      "image":"assets/d1.png",
      "message":"Fine, I'll do a check. Does the patient have a history of certain diseases?"
    },
    {
      "title":"Dr. Randy Wigham",
      "subtitle":"General | RSUD Gatot Subroto",
      "image":"assets/d1.png",
      "message":"Fine, I'll do a check. Does the patient have a history of certain diseases?"
    },
  ];
  int currentIndex = 0;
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
        title: Text("Message",
          style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 18
          ),),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: GestureDetector(onTap: (){
              showModalBottomSheet(
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(24)
                  )
                ),
                  isScrollControlled: true,
                  context: context,
                  builder: (context){
                    return SizedBox(
                      height: MediaQuery.of(context).size.height*0.9,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(height: 42,),
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: (){
                                    Navigator.pop(context);
                                  },
                                    child: Image.asset("assets/exit.png",)),
                                Expanded(
                                  child: Center(
                                    child: Text("Create New Message",
                                    style: TextStyle(
                                      fontSize:18 ,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black
                                    ),),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height:32 ,),
                            Row(mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  height:46 ,width: 303,
                                  child: SearchBar(
                                    shape: WidgetStatePropertyAll(
                                      RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                    ),
                                    backgroundColor: WidgetStatePropertyAll(
                                      Color.fromRGBO(242, 244, 247, 1),
                                    ),

                                    leading: Icon(Icons.search,color:Colors.grey,),
                                    hintText: "Search Message",
                                    hintStyle: WidgetStatePropertyAll(
                                        TextStyle(
                                          color:Colors.grey,
                                        )),
                                  ),
                                ),
                                SizedBox(width: 20,),
                                GestureDetector(onTap:(){
                                } ,
                                    child: Image.asset("assets/sort.png"))
                              ],
                            ),
                            SizedBox(height:24 ,),
                            SizedBox(
                              width:343 ,
                              height: 508,
                              child: Expanded(
                                child: ListView.builder(
                                    shrinkWrap: true,
                                    itemCount: doctors.length ,
                                    itemBuilder:(BuildContext context,int index){
                                      return Column(
                                        children: [
                                          GestureDetector(onTap: (){
                                            // Navigator.push(context, MaterialPageRoute(builder: (_)=>DoctorDetails()));
                                          },
                                            child: Padding(
                                              padding: const EdgeInsets.symmetric(vertical: 16),
                                              child: SizedBox(
                                                height: 50,
                                                child: Row(
                                                  children: [
                                                    CircleAvatar(radius: 25 ,backgroundImage: AssetImage(doctors[index]["image"]!),)
                                                    ,SizedBox(width: 12,),
                                                    Expanded(
                                                      child: Column(mainAxisAlignment: MainAxisAlignment.center,
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                              Text(doctors[index]["title"]!,style: TextStyle(
                                                                  color: Colors.black,
                                                                  fontSize:14.sp ,
                                                                  fontWeight: FontWeight.w600
                                                              ),),

                                                          SizedBox(height:2 ,),
                                                          Text(doctors[index]["subtitle"]!,style: TextStyle(
                                                              color: Colors.grey,
                                                              fontSize:10 ,
                                                              fontWeight: FontWeight.w400
                                                          ),),
                                                          SizedBox(height:8),
                                                        ],
                                                      ),
                                                    ),
                                                    // Divider(color: Colors.grey,thickness: 2,)
                                                  ],),

                                              ),
                                            ),
                                          ),
                                          Divider(color: Colors.black12,thickness: 1,)
                                        ],
                                      );
                                    }),
                              ),
                            ),

                          ],
                        ),
                      ),
                    );
                  });
            },
                child: Image.asset("assets/add_message.png")),
          )
        ],
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(height: 32,),
              //search bar & sortBy
              Row(
                children: [
                  SizedBox(
                    height:46 ,width: 303,
                    child: SearchBar(
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      backgroundColor: WidgetStatePropertyAll(
                        Color.fromRGBO(242, 244, 247, 1),
                      ),

                      leading: Icon(Icons.search,color:Colors.grey,),
                      hintText: "Search Message",
                      hintStyle: WidgetStatePropertyAll(
                          TextStyle(
                            color:Colors.grey,
                          )),
                    ),
                  ),
                  SizedBox(width: 20,),
                  GestureDetector(onTap:(){
                  } ,
                      child: Image.asset("assets/sort.png"))
                ],
              ),
              SizedBox(height:24,),
              SizedBox(
                width:343 ,
                child: ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: doctors.length ,
                    itemBuilder:(BuildContext context,int index){
                      return Column(
                        children: [
                          GestureDetector(onTap: (){
                           Navigator.push(context, MaterialPageRoute(builder: (_)=>ChatScreen()));
                          },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              child: SizedBox(
                                width:343 ,
                                child: Stack(
                                  children: [
                                    Row(crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                    CircleAvatar(radius: 30 ,backgroundImage: AssetImage(doctors[index]["image"]!),)
                                    ,SizedBox(width: 12,),
                                    Expanded(
                                      child: Column(mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(doctors[index]["title"]!,style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize:14.sp ,
                                                    fontWeight: FontWeight.w600
                                                ),),
                                              ),
                                              Text(" 7:11 PM ",style: TextStyle(
                                                  color: Colors.grey,
                                                  fontSize:10.sp ,
                                                  fontWeight: FontWeight.w400
                                              ),),
                                            ],
                                          ),
                                          SizedBox(height:2 ,),
                                          Text(doctors[index]["subtitle"]!,style: TextStyle(
                                              color: Colors.grey,
                                              fontSize:10 ,
                                              fontWeight: FontWeight.w400
                                          ),),
                                          SizedBox(height:8),
                                          SizedBox(
                                            height: 57,
                                            width: 197,
                                            child: Text(doctors[index]["message"]!,
                                              style: TextStyle(
                                                color: Colors.grey,
                                                fontSize:12.sp ,
                                                fontWeight: FontWeight.w400
                                            ),),
                                          )
                                        ],
                                      ),
                                    ),
                                     // Divider(color: Colors.grey,thickness: 2,)
                                  ],),
                                    if(index != 2)
                                     Positioned(
                                      right: 6,
                                      bottom: 35,
                                      child: Container(
                                        width: 20,
                                        height: 20,
                                        decoration: BoxDecoration(
                                          color: Colors.blue,
                                          borderRadius: BorderRadius.circular(5)
                                        ),
                                        child: Center(
                                          child: Text(
                                            "2",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 10,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),

                                  ],
                                ),

                              ),
                            ),
                          ),
                          Divider(color: Colors.black12,thickness: 1,)
                        ],
                      );
                    }),
              ),

            ],
          ),
        ),
      ) ,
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
                   // Navigator.push(context, MaterialPageRoute(builder: (_)=>Inbox()));
                  },child: Image.asset("assets/message-active.png", width: 24,)),
                  SizedBox(width: 72,),
                  GestureDetector(onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (_)=>BlocProvider(
  create: (context) => MyAppointmentBloc(Dio())..add(Appointment()),
  child: MyAppointment(),
)));
                    setState(() {
                      currentIndex=2;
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
