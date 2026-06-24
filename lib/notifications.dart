import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Notifications extends StatefulWidget {
  const Notifications({super.key});

  @override
  State<Notifications> createState() => _NotificationsState();
}

class _NotificationsState extends State<Notifications> {
  final List<Map<String, String>> notifications = [
    {
      "title": "Appointment Success",
      "subtitle":
      "Congratulations - your appointment is confirmed! We're looking forward to meeting with you and helping you achieve your goals.",
      "time": "1h ",
      "image": "assets/Icon.png",
    },
    {
      "title": "Schedule Changed",
      "subtitle":
      "You have successfully changed your appointment with Dr. Randy Wigham. Don’t forget to active your reminder.",
      "time": "5h ",
      "image": "assets/Icon(1).png",
    },
    {
      "title": "Video Call Appointment",
      "subtitle":
      "We'll send you a link to join the call at the booking details, so all you need is a computer or mobile device with a camera and an internet connection.",
      "time": "7h",
      "image": "assets/Icon(2).png",
    },
  ];
  final List<Map<String, String>> yesterday_notifications = [
  {
  "title": "Appointment Cancelled ",
  "subtitle":
  "You have successfully canceled your appointment with Dr. Randy Wigham. 50% of the funds will be returned to your account.",
  "time": "1d ",
  "image": "assets/Icon3.png",
},
{
"title": "New Payment Added!",
"subtitle":
"Your payment has been successfully linked with Docdoc.",
"time": "1d ",
"image": "assets/Icon4.png",
},];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
leading: Image.asset("assets/Button.png"),
        centerTitle: true,
        title: Text("Notification",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: 18
          ),),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: GestureDetector(onTap: (){
              Navigator.pop(context);
            },
                child: Image.asset("assets/Button-noti.png")),
          )
        ],
      ),
      body:SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              SizedBox(height: 32,),
              Row(
                children: [
                  Text("Today",
                    style: TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                        fontSize: 12
                    ),),
                  Spacer(),
                  Text("Mark all as read",
                    style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.w400,
                        fontSize: 12
                    ),),
                ],
              ),
              SizedBox(height:25,),
              ListView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: notifications.length ,
                  itemBuilder:(BuildContext context,int index){
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 25),
                      child: SizedBox(

                        width:375 ,
                        child: Center(
                          child: Row(crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                            SizedBox(height: 40,width: 40,child: Image.asset(notifications[index]["image"]!),)
                            ,SizedBox(width: 12,),
                            Expanded(
                              child: Column(mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(notifications[index]["title"]!,style: TextStyle(
                                          color: Colors.black,
                                          fontSize:14 ,
                                          fontWeight: FontWeight.w600
                                      ),),
                                      Spacer(),
                                      Text(notifications[index]["time"]!,style: TextStyle(
                                          color: Colors.grey,
                                          fontSize:10 ,
                                          fontWeight: FontWeight.w400
                                      ),),
                                    ],
                                  ),
                                  SizedBox(height:8 ,),
                                  Text(notifications[index]["subtitle"]!,style: TextStyle(
                                      color: Colors.grey,
                                      fontSize:12.sp ,
                                      fontWeight: FontWeight.w400
                                  ),),

                                ],
                              ),
                            )

                          ],),
                        ),
                      ),
                    );
                  }),
              Row(
                children: [
                  Text("Yesterday",
                    style: TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                        fontSize: 12
                    ),),
                ],
              ),
              SizedBox(height:25,),
              ListView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: yesterday_notifications.length ,
                  itemBuilder:(BuildContext context,int index){
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 25),
                      child: SizedBox(

                        width:375 ,
                        child: Center(
                          child: Row(crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 40,width: 40,child: Image.asset(yesterday_notifications[index]["image"]!),)
                              ,SizedBox(width: 12,),
                              Expanded(
                                child: Column(mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(yesterday_notifications[index]["title"]!,style: TextStyle(
                                            color: Colors.black,
                                            fontSize:14 ,
                                            fontWeight: FontWeight.w600
                                        ),),
                                        Spacer(),
                                        Text(yesterday_notifications[index]["time"]!,style: TextStyle(
                                            color: Colors.grey,
                                            fontSize:10 ,
                                            fontWeight: FontWeight.w400
                                        ),),
                                      ],
                                    ),
                                    SizedBox(height:8 ,),
                                    Text(yesterday_notifications[index]["subtitle"]!,style: TextStyle(
                                        color: Colors.grey,
                                        fontSize:12.sp ,
                                        fontWeight: FontWeight.w400
                                    ),),

                                  ],
                                ),
                              )

                            ],),
                        ),
                      ),
                    );
                  }),
            ],
          ),
        ),
      ) ,
    );
  }
}
