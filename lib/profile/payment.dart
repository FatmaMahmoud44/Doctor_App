import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Payment_ extends StatelessWidget {
  const Payment_({super.key});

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
        title: Text("Payment",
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
                child: Image.asset("assets/pay.png")),
          )
        ],
      ),
      body: Column(
        children: [
          buildOption("assets/paypal.png", "Paypal","***** ***** ***** 37842"),
          buildOption("assets/mastercard.png", "Master Card", "***** ***** ***** 42482"),
          buildOption("assets/applepay logo.png", "Apple Pay", "***** ***** ***** 37476"),
          buildOption("assets/Payoneer logo.png", "Payoneer", "***** ***** ***** 57643"),
          buildOption("assets/layer1.png", "Dana", "***** ***** ***** 10094"),
          Spacer(),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: GestureDetector(
              onTap: (){
              },
              child: Container(
                height: 52,
                width: 327,
                decoration: BoxDecoration(
                    color: Color.fromRGBO(36, 124, 255, 1),
                    borderRadius: BorderRadius.circular(15)
                ),
                child: Center(
                  child: Text("Add New",
                    style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.w600),),
                ),

              ),
            ),
          ),
        ],
      ),
    );
  }
  Widget buildOption(String image,String title,String no ){
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SizedBox(
        height: 88,
        width: 343,
        child: Row(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 40,
                width: 40,
                child: Image.asset(image)),

            SizedBox(width:14 ,),
            Column(mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                  fontWeight: FontWeight.w500
                ),),
                Text(no,
                  style: TextStyle(
                      color: Colors.grey,
                      fontSize: 10,
                      fontWeight: FontWeight.w400
                  ),)
              ],
            ),
            Spacer(),
            Text("Connected",
              style: TextStyle(
                  color: Colors.blue,
                  fontSize: 14,
                  fontWeight: FontWeight.w400
              ),)
          ],
        ),
      ),
    );
  }
}
