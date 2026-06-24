import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../Model/Appoinments_model.dart';
import '../../doctor_details.dart';

class Completed extends StatefulWidget {
  final List<AppointmentModel> data;
  const Completed({super.key, required this.data});

  @override
  State<Completed> createState() => _CompletedState();
}

class _CompletedState extends State<Completed> {
  final List<String> doctors =["assets/d1.png","assets/d2.png","assets/d3.png","assets/d4.png", "assets/d4.png",
  ];
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height:24 ,),
          ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: widget.data.length ,
              itemBuilder:(BuildContext context,int index){
                final appointment = widget.data[index];
                final doctor = appointment.doctor;
                final image = doctors[index % doctors.length];
                return GestureDetector(onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (_)=>DoctorDetails(doctor: doctor)));
                },
                  child:  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 12),
                    child: Container(
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                            )]
                      ),
                      height:190 ,
                      width:343 ,
                      child: Column(

                        //crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(height: 15,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 15),
                                child: Column( crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Appointment done",
                                      style: TextStyle(
                                          color: Colors.green,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400

                                      ),),
                                    SizedBox(height: 8,),
                                    Text(appointment.appointmentTime,style: TextStyle(
                                        color: Colors.grey,
                                        fontSize:12.sp ,
                                        fontWeight: FontWeight.w500
                                    ),)
                                  ],
                                ),
                              ),
                              Spacer(),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                child: Image.asset("assets/dots.png"),
                              )

                            ],
                          ),
                          Divider(color: Colors.black12,thickness: 1,),
                          SizedBox(
                            width: 330,

                            child: Row(children: [
                              SizedBox(height: 75,width: 75,child: Image.asset(image),)
                              ,SizedBox(width: 16,),
                              Column(mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(doctor.name,style: TextStyle(
                                      color: Colors.black,
                                      fontSize:16 ,
                                      fontWeight: FontWeight.w700
                                  ),),
                                  SizedBox(height:8 ,),
                                  Text(doctor.description,style: TextStyle(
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

                        ],
                      ),
                    ),
                  ),
                );
              }),
        ],
      ),
    );
  }
}
