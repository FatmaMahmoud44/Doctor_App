import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  List<bool> onOff = [false, false, false, false, false];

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
        title: Text("Notification",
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
            buildOption( "Notification from DocNow",0),
            Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
            buildOption("Sound",1),
            Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
            buildOption( "Vibrate",2),
            Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
            buildOption( "App Updates",3),
            Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
            buildOption( "Special Offers",4),
            Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),


          ],),
      ),
    );
  }

  Widget buildOption(String title , int index){
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Text(title,
            style: TextStyle(
                color: Colors.black,
                fontSize: 14,
                fontWeight: FontWeight.w400
            ),),
          Spacer(),
          GestureDetector(
            onTap: () {
              setState(() {
                onOff[index] = !onOff[index];
              });
            },
            child: Container(
              width: 45,
              height: 25,
              padding: EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: onOff[index] ? Colors.blue : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(20),
              ),
              child: AnimatedAlign(
                duration: Duration(milliseconds: 250),
                alignment:
                onOff[index] ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          )

        ],
      ),
    );
  }
}
