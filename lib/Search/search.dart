import 'package:dio/dio.dart';
import 'package:doctor_app/Search/Result.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../My_Appoiment/my_appoiment.dart';
import '../homepage.dart';
import '../inbox/inbox.dart';
import '../logic/HomePage/bloc.dart';
import '../logic/HomePage/events.dart';
import '../logic/My_Appoinment/bloc.dart';
import '../logic/My_Appoinment/events.dart';
import '../logic/user_profile/bloc.dart';
import '../logic/user_profile/events.dart';
import '../profile/profile.dart';

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {

  TextEditingController searchController = TextEditingController();
  bool isSearching = false;
  final List<Map<String,String>> doctors =[
    {
      "title":"Dr. Randy Wigham",
      "subtitle":"General | RSUD Gatot Subroto",
      "image":"assets/d1.png",
      "rate":"4.8 (4,279 reviews)"
    },
    {
      "title":"Dr. Jack Sulivan",
      "subtitle":"General | RSUD Gatot Subroto",
      "image":"assets/d2.png",
      "rate":"4.8 (4,279 reviews)"
    },
    {
      "title":"Dr. Randy Wigham",
      "subtitle":"General | RSUD Gatot Subroto",
      "image":"assets/d3.png",
      "rate":"4.8 (4,279 reviews)"
    },
    {
      "title":"Dr. Randy Wigham",
      "subtitle":"General | RSUD Gatot Subroto",
      "image":"assets/d4.png",
      "rate":"4.8 (4,279 reviews)"
    },
    {
      "title":"Dr. Randy Wigham",
      "subtitle":"General | RSUD Gatot Subroto",
      "image":"assets/d4.png",
      "rate":"4.8 (4,279 reviews)"
    },
  ];
  final List<String> speciality =[
    "All",
    "General",
    "Neurologic",
    "ENT"
  ];
  final List<String> rating =[
    "All",
    "5",
    "4",
    "3",
    "2"
  ];
  bool hastext = false;
  int currentIndex = 0;
  int selectedSpeciality = 0;
  int selectedRating = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(onTap:(){
          Navigator.pop(context);
        },
            child: Image.asset("assets/Button.png")),
        centerTitle: true,
        title: Text("Search",
          style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 18
          ),),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 32,),
            //search bar & sortBy
            Row(
              children: [
                SizedBox(
                  height:46 ,width: 303,
                  child: SearchBar(
                    controller: searchController,
                    onChanged: (value) {
                      setState(() {
                        isSearching = value.trim().isNotEmpty;
                      });
                    },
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
                  showModalBottomSheet(
                      isScrollControlled: true,

                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                            top: Radius.circular(24)
                        ),
                      ),
                      context: context,
                      builder: (context){
                        return StatefulBuilder(
                            builder: (context,setModalState){
                              return SizedBox(
                                height: MediaQuery.of(context).size.height*0.65,
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [

                                      SizedBox(height: 35,),
                                      Row(mainAxisAlignment: MainAxisAlignment.center,
                                        children: [Center(
                                          child: Text("Sort By",
                                            style:TextStyle(fontSize: 18,fontWeight: FontWeight.w600,color: Colors.black) ,),
                                        )],),
                                      Padding(
                                        padding: const EdgeInsets.all(16),
                                        child: Divider(thickness: 1,color: Colors.black12,),
                                      ),
                                      SizedBox(height: 25,),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 16),
                                        child: Text("Speciality",
                                            style:TextStyle(fontSize: 16,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black)),
                                      ),
                                      SizedBox(height: 24,),
                                      SizedBox(height: 60,
                                        child: ListView.builder(
                                            scrollDirection: Axis.horizontal,
                                            itemCount: speciality.length,
                                            itemBuilder:(context,int index){
                                              return Padding(
                                                padding: const EdgeInsets.symmetric(
                                                  horizontal: 16,
                                                  vertical: 10,
                                                ),
                                                child: GestureDetector(
                                                  onTap: (){
                                                    setModalState(() {
                                                      selectedSpeciality = index;
                                                    });
                                                  },
                                                  child: Container(
                                                    height: 51,
                                                    decoration:BoxDecoration(
                                                        color:selectedSpeciality == index ? Colors.blue : Color.fromRGBO(242, 244, 247, 1),
                                                        borderRadius: BorderRadius.circular(20)
                                                    ) ,
                                                    child:  Padding(
                                                      padding: const EdgeInsets.symmetric(horizontal: 20),
                                                      child: Center(
                                                        child: Text(speciality[index],
                                                          style: TextStyle(
                                                              color: selectedSpeciality == index ? Colors.white : Colors.grey,
                                                              fontSize: 14,
                                                              fontWeight: FontWeight.w400
                                                          ),),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            } ),
                                      ),
                                      SizedBox(height: 25,),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 16),
                                        child: Text("Rating",
                                            style:TextStyle(fontSize: 16,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black)),
                                      ),
                                      SizedBox(height: 24,),
                                      SizedBox(height: 60,
                                        child: ListView.builder(

                                            scrollDirection: Axis.horizontal,
                                            itemCount:rating.length,
                                            itemBuilder:(context,int index){

                                              return Padding(
                                                padding: const EdgeInsets.symmetric(
                                                  horizontal: 16,
                                                  vertical: 10,
                                                ),
                                                child: GestureDetector(
                                                  onTap: (){
                                                    setModalState(() {
                                                      selectedRating = index;
                                                    });
                                                  },
                                                  child: Container(
                                                    height: 51,
                                                    decoration:BoxDecoration(
                                                        color: selectedRating == index? Colors.blue : Color.fromRGBO(242, 244, 247, 1),
                                                        borderRadius: BorderRadius.circular(20)
                                                    ) ,
                                                    child:  Padding(
                                                      padding: const EdgeInsets.symmetric(horizontal: 20),
                                                      child: Row(
                                                        children: [
                                                          Icon(
                                                            Icons.star,
                                                            color: selectedRating == index? Colors.white : Colors.grey,),
                                                          SizedBox(width: 2,),
                                                          Center(
                                                            child: Text(rating[index],
                                                              style: TextStyle(
                                                                  color: selectedRating == index? Colors.white : Colors.grey,
                                                                  fontSize: 14,
                                                                  fontWeight: FontWeight.w400
                                                              ),),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            } ),
                                      ),
                                      Spacer(),
                                      Center(
                                        child: GestureDetector(
                                          onTap: (){
                                            Navigator.pop(context);
                                          },
                                          child: Container(
                                            height: 52,
                                            width: 311,
                                            decoration: BoxDecoration(
                                                color: Color.fromRGBO(36, 124, 255, 1),
                                                borderRadius: BorderRadius.circular(15)
                                            ),
                                            child: Center(
                                              child: Text("Done",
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
                        );

                      }
                      );
                } ,
                    child: Image.asset("assets/sort.png"))
              ],
            ),
            SizedBox(height: 32,),
            Expanded(
              child: isSearching ?
                Result() : Column(
                children: [

                  Row(
                    children: [
                      Text("Recent Search",style: TextStyle(
                          color: Colors.black,
                          fontSize:18 ,
                          fontWeight: FontWeight.w600
                      ),),
                      Spacer(),
                      Text("Clear All History",style: TextStyle(
                          color: Colors.blue,
                          fontSize:12 ,
                          fontWeight: FontWeight.w400
                      ),)
                    ],
                  ),
                  SizedBox(height: 16,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: SizedBox(
                      child: Column(
                        spacing: 10,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.access_time,color: Colors.grey,),
                              SizedBox(width: 5,),
                              Text("Dental",
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.grey
                                ),),
                              Spacer(),
                              Icon(Icons.close,color: Colors.grey,)
                            ],
                          ),
                          Row(
                            children: [
                              Icon(Icons.access_time,color: Colors.grey,),
                              SizedBox(width: 5,),
                              Text("General Medical Check",
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.grey
                                ),),
                              Spacer(),
                              Icon(Icons.close,color: Colors.grey,)
                            ],
                          ),
                          Row(
                            children: [
                              Icon(Icons.access_time,color: Colors.grey,),
                              SizedBox(width: 5,),
                              Text("Nearest Hospital",
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.grey
                                ),),
                              Spacer(),
                              Icon(Icons.close,color: Colors.grey,)
                            ],
                          ),
                          Row(
                            children: [
                              Icon(Icons.access_time,color: Colors.grey,),
                              SizedBox(width: 5,),
                              Text("Neurologic",
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.grey
                                ),),
                              Spacer(),
                              Icon(Icons.close,color: Colors.grey,)
                            ],
                          ),

                        ],
                      ),
                    ),
                  )
                ],
              ),
            )




          ],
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
                        //Navigator.push(context, MaterialPageRoute(builder: (_)=>Search()));
                      },
                      child: Container(height: 72,width: 72,decoration: BoxDecoration(borderRadius: BorderRadius.circular(30),color: Colors.blue,),child: Image.asset("assets/search-normal.png", width: 24))))),
            ]
        ),
      ),
    );
  }
}

