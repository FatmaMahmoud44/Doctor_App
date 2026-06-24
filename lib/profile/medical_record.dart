import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MedicalRecord extends StatelessWidget {
  const MedicalRecord({super.key});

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
        title: Text("Medical Record",
          style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 18
          ),),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: GestureDetector(onTap: (){
            },
                child: Image.asset("assets/back.png")),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 32,),
            Text("This Month",
            style: TextStyle(
              color:Colors.black ,
              fontSize:16 ,
              fontWeight: FontWeight.w600
            ),),
            SizedBox(height: 14,),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text("Feb 25",
                    style: TextStyle(
                        color:Colors.grey ,
                        fontSize:14 ,
                        fontWeight: FontWeight.w400
                    ),),
                  SizedBox(width:24 ,),
                  Text("End of observation",
                    style: TextStyle(
                        color:Colors.black ,
                        fontSize:14 ,
                        fontWeight: FontWeight.w600
                    ),),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text("Feb 25",
                    style: TextStyle(
                        color:Colors.grey ,
                        fontSize:14 ,
                        fontWeight: FontWeight.w400
                    ),),
                  SizedBox(width:24 ,),
                  Column(crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Blood Analysis",
                        style: TextStyle(
                            color:Colors.black ,
                            fontSize:14 ,
                            fontWeight: FontWeight.w600
                        ),),
                      SizedBox(height: 8,),
                      Text("red blood cell : 4.10 million cells/mcL \n hemogoblin : 142 grams/L \n hematocrit : 33.6% \n white blood cells : 3.850 cells/mcL",
                        style: TextStyle(
                            color:Colors.grey ,
                            fontSize:12 ,
                            fontWeight: FontWeight.w400
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                children: [
                  Text("Feb 25",
                    style: TextStyle(
                        color:Colors.grey ,
                        fontSize:14 ,
                        fontWeight: FontWeight.w400
                    ),),
                  SizedBox(width:24 ,),
                  Column(crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Blood Analysis",
                        style: TextStyle(
                            color:Colors.black ,
                            fontSize:14 ,
                            fontWeight: FontWeight.w600
                        ),),
                      SizedBox(height: 8,),
                      Text("red blood cell : 3.90 million cells/mcL \n hemogoblin : 122 grams/L \n hematocrit : 47.7% \n white blood cells : 4.300 cells/mcL",
                        style: TextStyle(
                            color:Colors.grey ,
                            fontSize:12 ,
                            fontWeight: FontWeight.w400
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 32,),

            Text("January",
              style: TextStyle(
                  color:Colors.black ,
                  fontSize:16 ,
                  fontWeight: FontWeight.w600
              ),),
            SizedBox(height: 14,),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                children: [
                  Text("Feb 25",
                    style: TextStyle(
                        color:Colors.grey ,
                        fontSize:14 ,
                        fontWeight: FontWeight.w400
                    ),),
                  SizedBox(width:24 ,),
                  Text("End of observation",
                    style: TextStyle(
                        color:Colors.black ,
                        fontSize:14 ,
                        fontWeight: FontWeight.w600
                    ),),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                children: [
                  Text("Feb 25",
                    style: TextStyle(
                        color:Colors.grey ,
                        fontSize:14 ,
                        fontWeight: FontWeight.w400
                    ),),
                  SizedBox(width:24 ,),
                  Column(crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Blood Analysis",
                        style: TextStyle(
                            color:Colors.black ,
                            fontSize:14 ,
                            fontWeight: FontWeight.w600
                        ),),
                      SizedBox(height: 8,),
                      Text("red blood cell : 4.30 million cells/mcL \n hemogoblin : 132 grams/L \n hematocrit : 37.7% \n white blood cells : 4.700 cells/mcL",
                        style: TextStyle(
                            color:Colors.grey ,
                            fontSize:12 ,
                            fontWeight: FontWeight.w400
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                children: [
                  Text("Feb 25",
                    style: TextStyle(
                        color:Colors.grey ,
                        fontSize:14 ,
                        fontWeight: FontWeight.w400
                    ),),
                  SizedBox(width:24 ,),
                  Column(crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Blood Analysis",
                        style: TextStyle(
                            color:Colors.black ,
                            fontSize:14 ,
                            fontWeight: FontWeight.w600
                        ),),
                      SizedBox(height: 8,),
                      Text("red blood cell : 3.90 million cells/mcL \n hemogoblin : 118 grams/L \n hematocrit : 38.7% \n white blood cells : 4.500 cells/mcL",
                        style: TextStyle(
                            color:Colors.grey ,
                            fontSize:12 ,
                            fontWeight: FontWeight.w400
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),



          ],
        ),
      ),
    );
  }
}
