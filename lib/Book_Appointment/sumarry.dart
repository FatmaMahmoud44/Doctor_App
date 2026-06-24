import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Model/doctor_model.dart';

class Sumarry extends StatefulWidget {
  final DoctorModel doctor;
  const Sumarry({super.key, required this.doctor});

  @override
  State<Sumarry> createState() => _SumarryState();
}

class _SumarryState extends State<Sumarry> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 41,),
          Row(
            children: [
              Text("Booking Information",
                style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize:16
                ),),
            ],
          ),
          SizedBox(height:24 ,),
          SizedBox(
            width: 327,
            height: 63,
            child: Row(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset("assets/Icon_sumarry.png",scale: 0.9,),
                SizedBox(width: 20,),
                Column(crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Date & Time",style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black
                    ),),
                    Text("Wednesday, 08 May 2023",style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey
                    ),),
                    Text(widget.doctor.startTime,style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey
                    ),),
                  ],
                )

              ],
            ),
          ),
          Divider(color: Colors.black12,thickness: 1,),
          SizedBox(
            width: 327,
            height: 63,
            child: Row(crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset("assets/Icon_summary.png",scale: 0.9,),
                SizedBox(width: 20,),
                Column(crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Appointment Type",style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.black
                    ),),
                    Text("In Person",style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey
                    ),),

                  ],
                ),

              ],
            ),
          ),
          Divider(color: Colors.black12,thickness: 1,),
          SizedBox(height: 32,),
          Text("Doctor Information",
            style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
                fontSize:16
            ),),
          SizedBox(height:16,),
          SizedBox(
            height:80 ,
            //width:327 ,
            child: Row(children: [
              SizedBox(height: 80,width: 80,child: Image.asset("assets/d1.png"),)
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
                  Text("${widget.doctor.specialization.name} | ${widget.doctor.description} ",style: TextStyle(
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
          SizedBox(height: 32,),
          Text("Payment Information",
            style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
                fontSize:16
            ),),
          SizedBox(height: 24,),
          SizedBox(
            height: 40,
            child:Row(
              children: [
                Image.asset("assets/paypal.png",scale: 0.9,),
                SizedBox(width: 10,),
                Column(crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Paypal",
                      style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: 14
                      ),),
                    Text("***** ***** ***** 37842",
                      style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.w400,
                          fontSize: 10
                      ),),
                  ],
                ),
                Spacer(),
                Container(
                  height: 38,
                  width: 80,
                  decoration: BoxDecoration(
                    border: BoxBorder.all(color: Colors.blue),
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text("Change",
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.w400,
                      fontSize: 12
                    ),),
                  ),
                ),


              ],
            ) ,
          ),
          SizedBox(height: 8,),




        ],
      ),
    );
  }
}
