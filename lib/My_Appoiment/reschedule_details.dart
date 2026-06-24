import 'package:doctor_app/homepage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

import '../doctor_details.dart';

class RescheduleDetails extends StatefulWidget {
  const RescheduleDetails({super.key});

  @override
  State<RescheduleDetails> createState() => _RescheduleDetailsState();
}

class _RescheduleDetailsState extends State<RescheduleDetails> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(onTap:(){
          Navigator.pop(context);
        },
            child: Image.asset("assets/Button.png")),
        centerTitle: true,
        title: Text("Details",
          style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 18
          ),),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25,vertical: 20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 60,),
            Row(mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Lottie.asset("assets/animation/success.json",
                        repeat: false,
                        width: 90,
                        height:90 ),
                    Text("Booking has been ",
                      style: TextStyle(
                          fontSize:20 ,
                          fontWeight:FontWeight.w500 ,
                          color:Colors.black
                      ),),
                    Text(" rescheduled",
                      style: TextStyle(
                          fontSize:20 ,
                          fontWeight:FontWeight.w500 ,
                          color:Colors.black
                      ),),
                  ],
                )
              ],
            ),
            SizedBox(height: 56.2,),
            Row(
              children: [
                Text("Booking Information",
                  style: TextStyle(
                      fontSize:16 ,
                      fontWeight:FontWeight.w600 ,
                      color:Colors.black
                  ),)
              ],
            ),
            SizedBox(height: 24,),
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
                      Text("08.30 AM",style: TextStyle(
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
                  Spacer(),
                  Container(
                    height: 38,
                    width: 83,
                    decoration: BoxDecoration(
                      border: BoxBorder.all(color: Colors.blue),
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text("Get Link",
                        style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.w400,
                            fontSize: 12
                        ),),
                    ),
                  ),

                ],
              ),
            ),
            Divider(color: Colors.black12,thickness: 1,),
            SizedBox(height: 24,),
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
                    Text("Dr. Randy Wigham",style: TextStyle(
                        color: Colors.black,
                        fontSize:16 ,
                        fontWeight: FontWeight.w700
                    ),),
                    SizedBox(height:8 ,),
                    Text("General | RSUD Gatot Subroto",style: TextStyle(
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
            Spacer(),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16,horizontal: 10),
              child: GestureDetector(
                onTap: (){
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=> Homepage()));
                },
                child: Container(
                  height: 52,
                  width: 327,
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
}
