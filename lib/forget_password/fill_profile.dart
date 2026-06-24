import 'package:doctor_app/forget_password/code_verification.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class FillProfile extends StatelessWidget {
  const FillProfile({super.key});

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
                  children: [Text("Fill Your Profile",
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color:Color.fromRGBO(36, 124, 255, 1)),),
                    SizedBox(height: 8,),
                    Text("Please take a few minutes to fill out your profile with as much detail as possible.",
                      style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          color:Colors.grey),),

                  ],
                ),),
            ),
            SizedBox(height: 5,),
            CircleAvatar(
              backgroundColor: Colors.white,
              maxRadius: 55,
              child:Stack(
                  children:[Image.asset("assets/image 1461.png",fit: BoxFit.cover,),
                  Positioned(bottom: 3,right: 0,
                      child: CircleAvatar(
                        radius: 15,
                        backgroundColor: Color.fromRGBO(248, 248, 248, 1),
                          child: Icon(Icons.mode_edit_outline_outlined,color: Colors.blue,size: 20,))),

                  ] )
            ),
            SizedBox(height:27 ,),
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
                    hintText: "Full Name",
                    hintStyle: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey
                    )
                ),
              ),
            ),
            SizedBox(height: 16,),
            Container(
              height:55 ,
              width: 327,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),border: BoxBorder.all(color: Colors.black12)
              ),
              child: TextFormField(
                obscureText: true,
                decoration: InputDecoration(
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(16),
                    hintText: "Email",
                    hintStyle: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey
                    )
                ),
              ),
            ),
            SizedBox(height: 16,),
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
                    hintText: "Birthday",
                    hintStyle: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey
                    )
                ),
              ),
            ),
            SizedBox(height: 16,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 26),
              child: IntlPhoneField(
                dropdownTextStyle:TextStyle(color: Colors.grey),
                decoration: InputDecoration(
                  labelText: "Phone Number",
                  labelStyle: TextStyle(color: Colors.grey),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.black12,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: Colors.black12,
                      width: 2,
                    ),
                  ),
                ),
                initialCountryCode: 'EG',
                onChanged:(phone){},
              ),
            ),




            SizedBox(height: 63,),
            GestureDetector(
              onTap: (){
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=> CodeVerification()));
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
