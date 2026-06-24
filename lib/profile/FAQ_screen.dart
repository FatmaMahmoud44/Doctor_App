import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FAQ extends StatefulWidget {
  const FAQ({super.key});

  @override
  State<FAQ> createState() => _FAQState();
}

class _FAQState extends State<FAQ> {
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
        title: Text("FAQ",
          style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 18
          ),),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal:16),
            child: GestureDetector(onTap: (){
            },
                child: Image.asset("assets/search_.png",)),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  SizedBox(
                    width: 281,
                    height: 40,
                    child: Text("What should I expect during a doctor's appointment?",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400
                    ),),
                  ),
                  Spacer(),
                  Icon(Icons.keyboard_arrow_up_rounded,color: Colors.black,)
                ],
              ),
              SizedBox(height: 12,),
              Text("During a doctor's appointment, you can expect to discuss your medical history, current symptoms or concerns, and any medications or treatments you are taking. The doctor will likely perform a physical exam and may order additional tests or procedures if necessary.",
                style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400
                ),),
              SizedBox(height: 24,),
              Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
              SizedBox(height:20 ,),
              buildOption("What should I bring to my doctor's appointment?"),
              Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
              buildOption("What if I need to cancel or reschedule my appointment?"),
              Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
              buildOption("How do I make an appointment with a doctor?"),
              Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
              buildOption("How early should I arrive for my doctor's appointment?"),
              Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
              buildOption("How long will my doctor's appointment take?"),
              Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
              buildOption("How much will my doctor's appointment cost?"),
              Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
              buildOption("What should I look for in a good doctor?"),
              Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
          
          
          
            ],
          ),
        ),
      ),
    );
  }
  Widget buildOption (String title){
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          SizedBox(
            width: 281,
            height: 40,
            child: Text(title,
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400
              ),),
          ),
          Spacer(),
          Icon(Icons.keyboard_arrow_down_outlined,color: Colors.black,)
        ],
      ),
    );

  }
}
