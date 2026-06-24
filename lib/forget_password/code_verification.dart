import 'package:doctor_app/forget_password/face_id.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';

class CodeVerification extends StatelessWidget {
  const CodeVerification({super.key});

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
                  children: [Text("OTP Verification",
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color:Color.fromRGBO(36, 124, 255, 1)),),
                    SizedBox(height: 8,),
                    Text("Add a PIN number to make your account more secure and easy to sign in.",
                      style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          color:Colors.grey),),

                  ],
                ),),
            ),
            SizedBox(height: 64,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Pinput(
                showCursor: false,
                length: 4,
                defaultPinTheme: PinTheme(
                  width: 75,
                  height: 80,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                focusedPinTheme: PinTheme(
                  width: 75,
                  height: 80,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.blue),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              )
            ),
            SizedBox(height: 371,),
            GestureDetector(
              onTap: (){
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=> FaceId()));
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
