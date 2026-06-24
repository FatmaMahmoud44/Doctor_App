import 'package:doctor_app/My_Appoiment/reschedule_details.dart';
import 'package:flutter/material.dart';

class Reschedule extends StatefulWidget {
  const Reschedule({super.key});

  @override
  State<Reschedule> createState() => _RescheduleState();
}

class _RescheduleState extends State<Reschedule> {
  int chooseIndex = -1;
  int selectedTimeIndex = -1;
  List<String> times = ["08.00 AM","08.30 AM","09.00 AM","09.30 AM","10.00 AM","11.00 AM"];
  int selectedIndex = 2;
  DateTime startDate = DateTime.now();
  List<DateTime> get visibleDays {
    return List.generate(7, (index) {
      return startDate.add(Duration(days: index));
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(onTap:(){
          Navigator.pop(context);
        },
            child: Image.asset("assets/Button.png")),
        centerTitle: true,
        title: Text("Reschedule",
          style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 18
          ),),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            SizedBox(height: 32,),
            Row(
              children: [
                Expanded(
                  child: Text("Select Date",
                    style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                        fontSize:16
                    ),),
                ),
                Text("Set Manual",
                  style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.w500,
                      fontSize:12
                  ),),
              ],
            ),
            SizedBox(height:24 ,),
            SizedBox(
              height: 70,
              width: 360,
              child: Center(
                child: Row(
                  children: [
                    IconButton(
                        onPressed: (){
                          setState(() {
                            startDate = startDate.subtract(Duration(days: 1));
                          });
                        },
                        icon: Icon(size: 20,
                          Icons.arrow_back_ios,
                          color: Colors.black,
                        )),
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: List.generate(
                            7, (index) {
                            final day = visibleDays[index];
                            final isSelected = index == selectedIndex;

                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedIndex = index;
                                });
                              },
                              child: AnimatedContainer(
                                duration: Duration(milliseconds: 200),
                                margin: EdgeInsets.symmetric(horizontal: 5),
                                height: isSelected ? 62 : 48,
                                width: isSelected ? 55 : 43,
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? Colors.blue
                                      : Color.fromRGBO(242, 244, 247, 1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      ["Mon","Tue","Wed","Thu","Fri","Sat","Sun"]
                                      [day.weekday - 1],
                                      style: TextStyle(
                                        color: isSelected
                                            ? Colors.white
                                            : Colors.grey,
                                        fontSize: isSelected ? 14 : 12,
                                        fontWeight: isSelected
                                            ? FontWeight.w600
                                            : FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      day.day.toString(),
                                      style: TextStyle(
                                        color: isSelected
                                            ? Colors.white
                                            : Colors.grey,
                                        fontSize: isSelected ? 14 : 12,
                                        fontWeight: isSelected
                                            ? FontWeight.w600
                                            : FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                        onPressed: (){
                          setState(() {
                            startDate = startDate.add(Duration(days: 1));
                          });
                        },
                        icon: Icon(size: 20,
                          Icons.arrow_forward_ios,
                          color: Colors.black,
                        )),
                  ],
                ),
              ) ,
            ),
            SizedBox(height:24 ,),
            Row(
              children: [
                Text("Available time",
                  style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      fontSize:16
                  ),),
              ],
            ),
            SizedBox(height:24 ,),
            SizedBox(
              height:175 ,
              // width: 327,
              child: GridView.builder(
                  physics:NeverScrollableScrollPhysics() ,
                  itemCount: times.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisExtent: 60
                  ),
                  itemBuilder: (context,index){
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 5),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedTimeIndex = index;
                          });
                        },
                        child: Container(
                          width: 158,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadiusGeometry.circular(20),
                            color: selectedTimeIndex == index
                                ? Colors.blue
                                : Color.fromRGBO(242, 244, 247, 1),
                          ),
                          child: Center(
                            child: Text(times[index],
                              style:TextStyle(
                                  color: selectedTimeIndex == index
                                      ? Colors.white
                                      : Colors.black12,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16
                              ) ,),
                          ),
                        ),
                      ),
                    );
                  }),
            ),
            SizedBox(height:24 ,),
            Row(
              children: [
                Text("Appointment Type",
                  style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      fontSize:16
                  ),),
              ],
            ),
            SizedBox(height:24 ,),
            Column(
              children: [
                buildOption("assets/person.png", "In Person", 0),
                SizedBox(height: 10,),
                Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
                buildOption("assets/videocall.png", "Video Call", 1),
                SizedBox(height: 10,),
                Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
                buildOption("assets/phonecall.png", "Phone Call", 2),
                SizedBox(height: 24,),
                Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),

                GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (_)=>RescheduleDetails()));
                  },
                  child: Container(
                    height: 52,
                    width: 327,
                    decoration: BoxDecoration(
                        color: Color.fromRGBO(36, 124, 255, 1),
                        borderRadius: BorderRadius.circular(15)
                    ),
                    child: Center(
                      child: Text("Reschedule",
                        style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.w600),),
                    ),

                  ),
                ),


              ],
            ),
          ],
        ),
      ),
    );
  }
  Widget buildOption (String image,String title ,int index){
    bool _isselected = chooseIndex == index;
    return InkWell(
      onTap: (){
        setState(() {
          chooseIndex = index;
        });
      },
      child:Row(
        children: [
          Image.asset(image , scale: 0.9,),
          SizedBox(width: 9.5,),
          Text(title,
            style: TextStyle(
                color: Colors.black,
                fontSize: 14,
                fontWeight: FontWeight.w400
            ),),
          Spacer(),
          AnimatedContainer(duration: Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _isselected ? Colors.blue : Colors.grey,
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
          )
        ],
      ) ,
    );

  }
}
