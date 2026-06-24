import 'package:doctor_app/homepage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FaceId extends StatelessWidget {
  const FaceId({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(height: 85,),
            Center(
              child: SizedBox(
                height:119,
                width:312,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                  children: [Text("Face ID",
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color:Color.fromRGBO(36, 124, 255, 1)),),
                    SizedBox(height: 8,),
                    Text("Add a Face ID to make your account more secure and easy to sign in.",
                      style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          color:Colors.grey),),

                  ],
                ),),
            ),
            SizedBox(height: 90,),
            Center(
              child: CircleAvatar(
                  backgroundColor: Color.fromRGBO(244, 248, 255, 1),
                  maxRadius: 110,
                  child:Image.asset("assets/face-scanner 1.png",fit: BoxFit.cover,)
              ),
            ),
            SizedBox(height: 185,),
            GestureDetector(
              onTap: (){
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=> Homepage()));
              },
              child: Container(
                height: 52,
                width: 311,
                decoration: BoxDecoration(
                    color: Color.fromRGBO(36, 124, 255, 1),
                    borderRadius: BorderRadius.circular(15)
                ),
                child: Center(
                  child: Text("Submit",
                    style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.w600),),
                ),

              ),
            ),

          ],
        ),
      ),

    );
  }
}
