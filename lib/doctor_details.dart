import 'package:dio/dio.dart';
import 'package:doctor_app/Book_Appointment/Book_Appoinment.dart';
import 'package:doctor_app/widgets/doctor_details_widgets/about_details.dart';
import 'package:doctor_app/widgets/doctor_details_widgets/location_details.dart';
import 'package:doctor_app/widgets/doctor_details_widgets/reviews_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'Model/doctor_model.dart';
import 'logic/book_details/bloc.dart';
import 'logic/book_details/events.dart';
import 'logic/doctors/bloc.dart';
import 'logic/doctors/events.dart';

class DoctorDetails extends StatefulWidget {
  final DoctorModel doctor;
  const DoctorDetails({super.key, required this.doctor});

  @override
  State<DoctorDetails> createState() => _DoctorDetailsState();
}

class _DoctorDetailsState extends State<DoctorDetails> {

  int selectedTap=0;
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
        title: Text(widget.doctor.name,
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
      body:Column(
        children: [
          SizedBox(height: 8,),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Stack(
              children: [SizedBox(
                height:80 ,
                //width:327 ,
                child: Row(children: [
                  SizedBox(height: 110,width: 110,child: Image.asset("assets/d1.png"),)
                  ,SizedBox(width: 16,),
                  Column(mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.doctor.name,style: TextStyle(
                          color: Colors.black,
                          fontSize:16 ,
                          fontWeight: FontWeight.w700
                      ),),
                      SizedBox(height:8 ,),
                      Text("${widget.doctor.specialization.name} | ${widget.doctor.description}",style: TextStyle(
                          color: Colors.grey,
                          fontSize:12 ,
                          fontWeight: FontWeight.w500
                      ),),
                      SizedBox(height:6),
                      Row(children: [
                        Icon(Icons.star,color: Colors.amber,),
                        Text("4.8 (4,279 reviews)",style: TextStyle(
                            color: Colors.grey,
                            fontSize:12.sp ,
                            fontWeight: FontWeight.w500
                        ),),
                      ],)
                    ],
                  ),

                ],),
              ),
                Positioned(right: -1,top: 12,child: SizedBox(height: 24,width: 24,child: Image.asset("assets/mini-message.png")))

              ]
            ),
          ),
          SizedBox(height: 24,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: SizedBox(
              height: 44,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(onTap: (){
                    setState(() {
                      selectedTap=0;
                    });
                   AboutDetails(doctor: widget.doctor,);
                  },
                    child: Column(
                      children: [
                        Text("About",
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
                        Text("Location",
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
                        Text("Reviews",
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
          ),
          SizedBox(height: 32,),
          if(selectedTap==0)
          Container(
           height: 421,
           width: 327,
           child: AboutDetails(doctor: widget.doctor,),
          ),
          if(selectedTap==1)
            Container(
              height: 421,
              width: 327,
              child: BlocProvider(
  create: (context) => DoctorsBloc(Dio())..add(RecommendationsEvent()),
  child: LocationDetails(doctor:widget.doctor,),
),
            ),
          if(selectedTap==2)
            Container(
              height: 421,
              width: 327,
              child: ReviewsDetails(),
            ),

          SizedBox(height: 23,),
          GestureDetector(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (_)=>BlocProvider(
  create: (context) => StoreAppointmentBloc (Dio()),
  child: BookAppoinment(doctor: widget.doctor,),
)));
            },
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Container(
                height: 52,
                width: 327,
                decoration: BoxDecoration(
                    color: Color.fromRGBO(36, 124, 255, 1),
                    borderRadius: BorderRadius.circular(15)
                ),
                child: Center(
                  child: Text("Make An Appointment",
                    style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.w600),),
                ),

              ),
            ),
          ),


        ],
      ) ,

    );
  }
}
