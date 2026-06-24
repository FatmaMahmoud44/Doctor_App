import 'package:doctor_app/notifications.dart';
import 'package:doctor_app/profile/FAQ_screen.dart';
import 'package:doctor_app/profile/language_screen.dart';
import 'package:doctor_app/profile/security_screen.dart';
import 'package:doctor_app/sign_in.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'notification.dart';

class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {
  TextEditingController textController = TextEditingController();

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
        title: Text("Setting",
          style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 18
          ),),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 8),
        child: Column(
          children: [
          SizedBox(height: 32,),
            GestureDetector(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (_)=>NotificationScreen()));
              },
                child: buildOption("assets/ring.png", "Notification")),
            Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
            GestureDetector(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (_)=>FAQ()));
              },
                child: buildOption("assets/message-question.png", "FAQ")),
            Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
            GestureDetector(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (_)=>SecurityScreen()));
              },
                child: buildOption("assets/lock.png", "Security")),
            Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
            GestureDetector(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (_)=>LanguageScreen()));
              },
                child: buildOption("assets/language-square.png", "Language")),
            Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
            GestureDetector(
              onTap: (){
                showDialog(
                  context: context,
                  builder: (context) {
                    return Dialog(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(height: 16,),
                          Center(
                            child: Text(
                              "Logout",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          SizedBox(height: 9),
                          Text(
                            "You’ll need to enter your username ",
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            " and password next time ",
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            "you want to login ",
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(height: 25),
                          Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 1,),
                          SizedBox(
                            width: 270,
                            height: 40,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.center,
                              spacing: 30,
                              children: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  child: Text("Cancel",
                                    style: TextStyle(
                                        color: Colors.blue,
                                        fontSize: 16,
                                        fontWeight:FontWeight.w500
                                    ),
                                  ),
                                ),
                                VerticalDivider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
                                TextButton(
                                  onPressed: () {
                                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=> SignIn()));
                                  },
                                  child: Text("Logout",
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontSize: 16,
                                    fontWeight:FontWeight.w500
                                  ),),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Image.asset("assets/logout.png",scale: 0.9,),
                    SizedBox(width:12 ,),
                    Text("Logout",
                      style: TextStyle(
                          color: Colors.red,
                          fontSize: 14,
                          fontWeight: FontWeight.w400
                      ),),
                    Spacer(),
                    Icon(Icons.arrow_forward_ios,color: Colors.black,size: 18)
                  ],
                ),
              ),
            ),
            Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),


        ],),
      ),
    );
  }

  Widget buildOption(String image,String title){
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Image.asset(image),
          SizedBox(width:12 ,),
          Text(title,
          style: TextStyle(
            color: Colors.black,
            fontSize: 14,
            fontWeight: FontWeight.w400
          ),),
          Spacer(),
          Icon(Icons.arrow_forward_ios,color: Colors.black,size: 18,)
        ],
      ),
    );
  }
}
