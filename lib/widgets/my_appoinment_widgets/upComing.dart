import 'package:doctor_app/My_Appoiment/reschedule.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../Model/Appoinments_model.dart';
import '../../doctor_details.dart';

class Upcoming extends StatefulWidget {
  final List<AppointmentModel> data;
  const Upcoming({super.key, required this.data});

  @override
  State<Upcoming> createState() => _UpcomingState();
}

class _UpcomingState extends State<Upcoming> {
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
              itemCount: doctors.length ,
              itemBuilder:(BuildContext context,int index){
                final appointment = widget.data[index];
                final doctor = appointment.doctor;
                final image = doctors[index % doctors.length];
                return GestureDetector(onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (_)=>DoctorDetails(doctor: doctor,)));
                },
                  child:  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20,),
                    child: Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                            blurRadius:5,
                              )]
                            ),
                            height:181 ,
                            width:344 ,
                            child: Column(crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  height:95 ,
                                  //width:327 ,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 15),
                                    child: Row(
                                      children: [

                                      SizedBox(height: 74,width: 74,child: Image.asset(image),)
                                      ,SizedBox(width: 16,),
                                      Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(doctor.name,style: TextStyle(
                                              color: Colors.black,
                                              fontSize:16 ,
                                              fontWeight: FontWeight.w700
                                          ),),
                                          SizedBox(height:8 ,),
                                          Text(doctor.specialization.name!,style: TextStyle(
                                              color: Colors.grey,
                                              fontSize:12 ,
                                              fontWeight: FontWeight.w500
                                          ),),
                                          SizedBox(height:6),
                                          Text(appointment.appointmentTime,style: TextStyle(
                                              color: Colors.grey,
                                              fontSize:12.sp ,
                                              fontWeight: FontWeight.w500
                                          ),)
                                        ],
                                      ),

                                    ],),
                                  ),
                                ),
                                Divider(color: Colors.black12,thickness: 1,),
                                Row(mainAxisAlignment:MainAxisAlignment.center ,
                                  spacing: 30,
                                  children: [
                                    Container(
                                      height: 38,
                                      width: 148,
                                      decoration: BoxDecoration(
                                        border: BoxBorder.all(color: Colors.blue),
                                        shape: BoxShape.rectangle,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Center(
                                        child: Text("Cancel Appointment",
                                          style: TextStyle(
                                              color: Colors.blue,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 12
                                          ),),
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: (){
                                        Navigator.push(context, MaterialPageRoute(builder: (_)=>Reschedule()));
                                      },
                                      child: Container(
                                        height: 38,
                                        width: 148,
                                        decoration: BoxDecoration(
                                          color: Colors.blue,
                                          shape: BoxShape.rectangle,
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: Center(
                                          child: Text("Reschedule",
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 12
                                            ),),
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                                                    ),
                          ),
                          Positioned(right: 23,top: 22,child: SizedBox(height: 24,width: 24,child: Image.asset("assets/mini-message.png")))

                        ]
                    ),
                  ),
                );
              }),
        ],
      ),
    );
  }
}
