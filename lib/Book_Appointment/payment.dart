import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Payment extends StatefulWidget {
  const Payment({super.key});

  @override
  State<Payment> createState() => _PaymentState();
}

class _PaymentState extends State<Payment> {
  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Payment Option",
          style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize:16
          ),),
        SizedBox(height: 24,),
        SizedBox(
          width: 323,
          child:Column(
            children: [
              buildOption("Credit Card", 0),
              SizedBox(height: 24,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(children: [
                  Image.asset("assets/mastercard.png",scale: 0.9,),
                  SizedBox(width: 3,),
                  Text("Master Card",
                    style:TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Colors.black
                    ) ,)
                ],),
              ),
              SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(children: [
                  Image.asset("assets/american.png",scale: 0.9,),
                  SizedBox(width: 3,),
                  Text("American Express",
                    style:TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.black
                    ) ,)
                ],),
              ),
              SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(children: [
                  Image.asset("assets/Group 1000004780.png",scale: 0.9,),
                  SizedBox(width: 3,),
                  Text("Capital One",
                    style:TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.black
                    ) ,)
                ],),
              ),
              SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(children: [
                  Image.asset("assets/Group 1000004781.png",scale: 0.9,),
                  SizedBox(width: 3,),
                  Text("Barclays",
                    style:TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.black
                    ) ,)
                ],),
              ),
              SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
              ),
              SizedBox(height: 24,),
              buildOption("Bank Transfer", 1),
              SizedBox(height: 24,),
              buildOption("Paypal", 2),
              SizedBox(height: 135,),



            ],
          ) ,
        )

      ],
    );
  }
  int chooseIndex = -1;
  Widget buildOption(String title , index){
    bool _isselected = chooseIndex == index;
    return InkWell(
      onTap: (){
        setState(() {
          chooseIndex = index;
        });
      },
      child: Row(
        children: [
          AnimatedContainer(
              duration: Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: _isselected ? Colors.blue:Colors.grey,
                width: 1.5,
              )

            ),
            child: _isselected ? Center(
              child:Container(
                height: 12,
                width: 12,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.blue
                ),
              ) ,): null
          ),
          SizedBox(width: 8,),
          Text(title,
            style: TextStyle(
                color: Colors.black,
                fontSize: 14,
                fontWeight: FontWeight.w600
            ),)
        ],
      ),
    );

  }
}
