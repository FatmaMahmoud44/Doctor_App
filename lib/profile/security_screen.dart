import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SecurityScreen extends StatefulWidget {
  const SecurityScreen({super.key});

  @override
  State<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends State<SecurityScreen> {
  List<bool> onOff = [false, false, false];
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
        title: Text("Security",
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
            buildOption( "Remember password",0),
            Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
            buildOption("Face ID",1),
            Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
            buildOption( "PIN",2),
            Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Text("Google Authenticator",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.w400
                    ),),
                  Spacer(),
                  Icon(Icons.arrow_forward_ios,color: Colors.black,size: 15,)
                ],
              ),
            ),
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
