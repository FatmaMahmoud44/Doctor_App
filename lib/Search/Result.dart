import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

import '../doctor_details.dart';
import '../logic/doctors/bloc.dart';
import '../logic/doctors/states.dart';

class Result extends StatefulWidget {
  const Result({super.key});

  @override
  State<Result> createState() => _ResultState();
}

class _ResultState extends State<Result> {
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
  int selectedSpeciality = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 60,
          child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: speciality.length,
              itemBuilder:(context,int index){
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 10,
                  ),
                  child: GestureDetector(
                    onTap: (){
                      setState(() {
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
        SizedBox(height: 24,),
        Text("20 founds",
          style:TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black) ,),
        SizedBox(height: 24,),
        SizedBox(
          height: 402,
          child: BlocBuilder<DoctorsBloc, DoctorsStates>(
  builder: (context, state) {
    if(state is DoctorLoadingState){
      return Center(child: Lottie.asset("assets/animation/Trail loading.json" ,width: 150,
        height: 150,),);
    }
    if(state is DoctorSuccessState){
      final doc = state.doctors.data;
      return ListView.builder(
        // physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: doc.length ,
          itemBuilder:(BuildContext context,int index){

            return GestureDetector(onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (_)=>DoctorDetails(doctor: doc[index] )));
            },
              child: SizedBox(
                height:126 ,
                width:343 ,
                child: Row(children: [
                  SizedBox(height: 110,width: 110,child: Image.asset(doctors[index]['image']!),)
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
                      Text("${doc[index].specialization} | ${doc[index].description}",style: TextStyle(
                          color: Colors.grey,
                          fontSize:12 ,
                          fontWeight: FontWeight.w500
                      ),),
                      SizedBox(height:12.5),
                      Row(children: [
                        Icon(Icons.star,color: Colors.amber,),
                        Text("4.8",style: TextStyle(
                            color: Colors.grey,
                            fontSize:12 ,
                            fontWeight: FontWeight.w500
                        ),),
                        SizedBox(width: 4,),
                        Text("(4,279 reviews)",style: TextStyle(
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
        )
      ],
    )
    ;
  }
}
