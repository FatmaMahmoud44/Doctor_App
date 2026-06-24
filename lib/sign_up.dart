import 'package:doctor_app/logic/signup/bloc.dart';
import 'package:doctor_app/logic/signup/events.dart';
import 'package:doctor_app/logic/signup/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:lottie/lottie.dart';

import 'forget_password/fill_profile.dart';
import 'homepage.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController passwordcontroller = TextEditingController();
  final TextEditingController phonecontroller = TextEditingController();
  @override
  void dispose() {
    emailcontroller.dispose();
    passwordcontroller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocListener<SignUpBloc,SignUpStates>(listener: (context, state){
        if(state is SignUpLoadingState){
          showDialog(context: context, builder: (_)=>Center(child: Lottie.asset("assets/animation/Trail loading.json" ,width: 150,
            height: 150,),));
        }
        else if(state is SignUpSuccessState ){
          Navigator.of(context).pop();
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.model.message?? "Account Created Successfully",
              )));
          Navigator.pushReplacement(context,
              MaterialPageRoute(
                  builder: (_)=> FillProfile()
              ));
        }
        else if(state is SignUpErrorState){
          Navigator.of(context).pop();
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message,
                style: TextStyle(
                    color: Colors.red
                ),)));
        }
      },
      child:Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(height: 85,),
            Center(
              child: SizedBox(
                height:119,
                width:312,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                  children: [Text("Create Account",
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color:Color.fromRGBO(36, 124, 255, 1)),),
                    SizedBox(height: 8,),
                    Text("Sign up now and start exploring all that our app has to offer. We're excited to welcome you to our community!",
                      style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          color:Colors.grey),),

                  ],
                ),),
            ),
            SizedBox(height: 17,),
            Container(
              height:55 ,
              width: 327,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),border: BoxBorder.all(color: Colors.black12)
              ),
              child: TextFormField(
                controller:emailcontroller ,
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
                controller:passwordcontroller,
                obscureText: true,
                decoration: InputDecoration(
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(16),
                    hintText: "Password",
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
                controller:phonecontroller ,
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

            SizedBox(height: 32,),
            GestureDetector(
              onTap: (){
                final email = emailcontroller.text.trim();
                final password = passwordcontroller.text.trim();
                final phone = phonecontroller.text.trim();
                if(email.isNotEmpty && password.isNotEmpty && phone.isNotEmpty){
                  context.read<SignUpBloc>().add(SignUpButton(email: email, password: password, phone: phone));
                }else{
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('please fill all fields')),);
                }
              },
              child: Container(
                height: 52,
                width: 311,
                decoration: BoxDecoration(
                    color: Color.fromRGBO(36, 124, 255, 1),
                    borderRadius: BorderRadius.circular(15)
                ),
                child: Center(
                  child: Text("Create Account",
                    style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.w600),),
                ),

              ),
            ),
            SizedBox(height: 46,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(children: [
                Expanded(child: Divider(
                  color: Colors.grey,
                  thickness: 0.7,
                )),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("Or sign in with",style: TextStyle(color: Colors.grey),),
                ),
                Expanded(child: Divider(
                  color: Colors.grey,
                  thickness: 0.7,
                )),
              ],),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(mainAxisAlignment: MainAxisAlignment.center,
                spacing: 32,
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Color.fromRGBO(245, 245, 245, 1),
                    child: Image.asset("assets/Logo.png"),
                  ),
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Color.fromRGBO(245, 245, 245, 1),
                    child: Image.asset("assets/Login alternative.png"),
                  ),
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Color.fromRGBO(245, 245, 245, 1),
                    child: Image.asset("assets/Logo(1).png"),
                  )
                ],),
            ),
            SizedBox(height: 32,),
            RichText(textAlign: TextAlign.center,
                text:TextSpan(
                    children: [
                      TextSpan(
                          text: "By logging, you agree to our",
                          style: TextStyle(
                              color: Colors.grey,
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w400
                          )
                      ),
                      TextSpan(
                          text: " Terms & Conditions ",
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w400
                          )
                      ),
                      TextSpan(
                          text: " and ",
                          style: TextStyle(
                              color: Colors.grey,
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w400
                          )
                      ),
                      TextSpan(
                          text: "\n PrivacyPolicy.",
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w400
                          )
                      ),
                    ]
                )
            ),
            SizedBox(height: 30,),
            RichText(textAlign: TextAlign.center,
                text:TextSpan(
                    children: [
                      TextSpan(
                          text: "Already have an account yet? ",
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w400
                          )
                      ),
                      TextSpan(
                          text: "Sign Up",
                          style: TextStyle(
                              color: Color.fromRGBO(36, 124, 255, 1),
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w400
                          )
                      ),
                    ]
                )
            ),
          ],
        ),
      ), )
      

    );
  }
}
