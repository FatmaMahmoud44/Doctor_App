import 'package:dio/dio.dart';
import 'package:doctor_app/doctor_details.dart';
import 'package:doctor_app/logic/doctors/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

import 'logic/doctors/events.dart';
import 'logic/doctors/states.dart';

class RecommendationDoctor extends StatefulWidget {
  const RecommendationDoctor({super.key});

  @override
  State<RecommendationDoctor> createState() => _RecommendationDoctorState();
}

class _RecommendationDoctorState extends State<RecommendationDoctor> {
  final List<Map<String,String>> doctors =[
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
  int selectedSpeciality = 0;
  int selectedRating = 0;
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
        title: Text("Recommendation Doctor",
          style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 18
          ),),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: GestureDetector(onTap: (){
            },
                child: Image.asset("assets/back.png")),
          )
        ],
      ),
      body:SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              SizedBox(height: 32,),
              Row(
                children: [
                  SizedBox(
                    height:46 ,width: 305,
                    child: SearchBar(
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                     backgroundColor: WidgetStatePropertyAll(
                        Color.fromRGBO(245, 245, 245, 1),
              ),

                     leading: Icon(Icons.search,color:Colors.grey,),
                      hintText: "Search",
                      hintStyle: WidgetStatePropertyAll(
                          TextStyle(
                            color:Colors.grey,
                          )),
                    ),
                  ),
          SizedBox(width: 15,),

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
              SizedBox(height:25,),
              BlocBuilder<DoctorsBloc, DoctorsStates>(
              builder: (context, state) {
                if(state is DoctorLoadingState){
                  return Center(child: Lottie.asset("assets/animation/Trail loading.json" ,width: 150,
                    height: 150,),);
                }
                if(state is DoctorSuccessState){
                  final doc = state.doctors.data;

                  return ListView.builder(
                      shrinkWrap: true,
                      itemCount: doctors.length ,
                      itemBuilder:(BuildContext context,int index){
                        return GestureDetector(onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (_)=>BlocProvider(
  create: (context) => DoctorsBloc(Dio())..add(RecommendationsEvent()),
  child: DoctorDetails(doctor:doc[index]),
)));
                        },
                          child: SizedBox(
                            height:126 ,
                            width:343 ,
                            child: Row(children: [
                              SizedBox(height: 110,width: 110,child: Image.asset(doctors[index]["image"]!),)
                              ,SizedBox(width: 16,),
                              Column(mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(doc[index].name,style: TextStyle(
                                      color: Colors.black,
                                      fontSize:16 ,
                                      fontWeight: FontWeight.w700
                                  ),),
                                  SizedBox(height:8 ,),
                                  Text("${doc[index].specialization.name} | ${doc[index].description} ",style: TextStyle(
                                      color: Colors.grey,
                                      fontSize:12 ,
                                      fontWeight: FontWeight.w500
                                  ),),
                                  SizedBox(height:12.5),
                                  Row(children: [
                                    Icon(Icons.star,color: Colors.amber,),
                                    Text(doctors[index]["rate"]!,style: TextStyle(
                                        color: Colors.grey,
                                        fontSize:12 ,
                                        fontWeight: FontWeight.w500
                                    ),),
                                  ],)
                                ],
                              )

                            ],),
                          ),
                        );
                      });
                }
                if(state is DoctorErrorState){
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

            ],
          ),
        ),
      ) ,
    );
  }
}
