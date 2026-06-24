import 'package:doctor_app/forget_password/fill_profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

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
                  children: [Text("Forgot Password",
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color:Color.fromRGBO(36, 124, 255, 1)),),
                    SizedBox(height: 8,),
                    Text("At our app, we take the security of your information seriously.",style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color:Colors.grey),),

                  ],
                ),),
            ),
            SizedBox(height: 10,),
            Container(
              height:55 ,
              width: 327,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),border: BoxBorder.all(color: Colors.black12)
              ),
              child: TextFormField(
                decoration: InputDecoration(
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(16),
                    hintText: "Email or Phone Number",
                    hintStyle: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey
                    )
                ),
              ),
            ),
            SizedBox(height: 440,),
            GestureDetector(
              onTap: (){
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=> FillProfile()));
              },
              child: Container(
                height: 52,
                width: 311,
                decoration: BoxDecoration(
                    color: Color.fromRGBO(36, 124, 255, 1),
                    borderRadius: BorderRadius.circular(15)
                ),
                child: Center(
                  child: Text("Reset Password",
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
