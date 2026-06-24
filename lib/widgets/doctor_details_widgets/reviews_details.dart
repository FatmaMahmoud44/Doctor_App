import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReviewsDetails extends StatefulWidget {
  const ReviewsDetails({super.key});

  @override
  State<ReviewsDetails> createState() => _ReviewsDetailsState();
}

class _ReviewsDetailsState extends State<ReviewsDetails> {
  @override
  final List<Map<String,String>> users =[
    {
      "name":"Jane Cooper",
      "image":"assets/Rectangle.png",
      "rate":"assets/Frame 33858.png",
      "review":"As someone who lives in a remote area with limited access to healthcare, this telemedicine app has been a game changer for me. I can easily schedule virtual appointments with doctors and get the care I need without having to travel long distances."
    },
    {
      "name":"Robert Fox",
      "image":"assets/Rectangle 318.png",
      "rate":"assets/Frame 33858.png",
      "review":"I was initially skeptical about using a telemedicine app but this app has exceeded my expectations. The doctors are highly qualified and provide excellent care."
    },
    {
      "name":"Jacob Jones",
      "image":"assets/Rectangle 318.png",
      "rate":"assets/Frame 33858.png",
      "review":"As someone who lives in a remote area ..."
    },

  ];
  int yes = -1;
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Expanded(
        child: Stack(
          children: [
            ListView.builder(
            scrollDirection: Axis.vertical,
              shrinkWrap: true,
              itemCount: users.length,
              itemBuilder: (context,int index){
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: SizedBox(
                width:327 ,
               child: Row(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                   Image.asset(users[index]["image"]!),

                   SizedBox(width: 10),

                   Expanded(
                     child: Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         Row(
                           children: [
                             Expanded(
                               child: Text(
                                 users[index]["name"]!,
                                 style: TextStyle(
                                   fontSize: 16,
                                   fontWeight: FontWeight.w600,
                                 ),
                               ),
                             ),
                             Text(
                               "Today",
                               style: TextStyle(
                                 color: Colors.grey,
                               ),
                             ),
                           ],
                         ),

                         SizedBox(height: 8),

                         SizedBox(
                           height: 20,
                           width: 120,
                           child: Image.asset(users[index]["rate"]!),
                         ),

                         SizedBox(height: 10),

                         Text(
                           users[index]["review"]!,
                           style: TextStyle(
                             fontSize: 12.sp,
                             color: Colors.grey,
                           ),
                         ),
                       ],
                     ),
                   ),
                 ],
               )
               /* child: Row(
                  children: [
                    Image.asset(users[index]["image"]!),
                    SizedBox(width: 10,),
                    Expanded(
                      child: Column(
                        children: [
                          Row(mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(users[index]["name"]!,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black
                                ),),
                              Spacer(),
                              Text("Today",
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.grey
                                ),)
                            ],
                          ),
                          SizedBox(height: 8,),
                          SizedBox(
                              height: 20,
                              width:120,
                              child: Image.asset(users[index]["rate"]! ,)),
                          SizedBox(height: 10,),
                          Text(users[index]["review"]!,

                            style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: Colors.grey
                            ),)
                        ],
                      ),
                    )
                  ],
                ),*/
              ),
            );
          }),
            Positioned(
              bottom: 0,
              right: 0,
              child: FloatingActionButton(
                onPressed: () {
                  showModalBottomSheet(
                    backgroundColor: Colors.white,
                    context: context,
                    builder: (context) {
                      return Column(crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(height: 50,),
                          Text("Give Rate",
                          style:TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.black
                          ) ,),
                          SizedBox(height: 16,),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Divider(thickness: 1,color: Colors.black12,),
                          ),
                          SizedBox(height: 25,),
                          Row(mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                            GestureDetector(onTap:(){
                              setState(() {
                                 yes = 0;
                              });

                            },
                                child: Icon(size: 50,Icons.star,color: yes>=0 ? Colors.amber:Color.fromRGBO(242, 244, 247, 1),))
                          ,
                            GestureDetector(onTap:(){
                              setState(() {
                                yes =1;
                              });

                            },
                                child: Icon(size: 50,Icons.star,color: yes>=1 ? Colors.amber:Color.fromRGBO(242, 244, 247, 1),))
              ,
                            GestureDetector(onTap:(){
                              setState(() {
                                yes = 2;
                              });

                            },
                                child: Icon(size: 50,Icons.star,color: yes>=2 ? Colors.amber:Color.fromRGBO(242, 244, 247, 1)))
              ,
                            GestureDetector(onTap:(){
                              setState(() {
                                yes = 3;
                              });

                            },
                                child: Icon(size: 50,Icons.star,color: yes>=3 ? Colors.amber:Color.fromRGBO(242, 244, 247, 1),))
              ,
                            GestureDetector(onTap:(){
                              setState(() {
                                yes = 4;
                              });

                            },
                                child: Icon(size: 50,Icons.star,color: yes == 4 ? Colors.amber:Color.fromRGBO(242, 244, 247, 1),))

                          ],),
                          SizedBox(height: 32,),
                          Text("Share your feedback about ",
                            style:TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.black
                            ) ,),
                          Text(" the doctor",
                            style:TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.black
                            ) ,),
                          SizedBox(height: 18,),
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: Container(
                              height: 93,
                              width: 344,
                              padding: EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: Color.fromRGBO(242, 244, 247, 1)
                              ),
                              child: TextField(
                                decoration: InputDecoration(

                                  hintText: "Your review",
                                  hintStyle: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.grey
                                  )
                                ),
                              ),
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 52,
                              width: 327,
                              decoration: BoxDecoration(
                                color: Colors.blue,
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: const Center(
                                child: Text(
                                  "Done",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
                backgroundColor: Colors.blue,
                child: Icon(Icons.add,color: Colors.white,),
              ),
            ),]
        ),
      ),
    );
  }
}
