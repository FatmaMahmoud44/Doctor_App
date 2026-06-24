import 'package:flutter/material.dart';

class VideocallScreen extends StatefulWidget {
  const VideocallScreen({super.key});

  @override
  State<VideocallScreen> createState() => _VideocallScreenState();
}

class _VideocallScreenState extends State<VideocallScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Stack(
        children: [
          Center(
              child: Image.asset("assets/asiandoctor.png",
                fit: BoxFit.cover,
                scale: 0.01,)),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 40,),
                GestureDetector(onTap: (){
                  Navigator.pop(context);
                },
                    child: Image.asset("assets/Button.png")),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 48),
                  child: Row(mainAxisAlignment: MainAxisAlignment.center,
                    spacing:20,
                    children: [
                      CircleAvatar(
                        backgroundColor: Color.fromRGBO(0, 0, 0, 0.16),
                        radius: 30,
                        child: Icon(Icons.volume_up,color: Colors.white,),
                      ),
                      CircleAvatar(
                        backgroundColor: Color.fromRGBO(0, 0, 0, 0.16),
                        radius: 30,
                        child: Icon(Icons.videocam,color: Colors.white,),
                      ),
                      CircleAvatar(
                        backgroundColor: Color.fromRGBO(0, 0, 0, 0.16),
                        radius: 30,
                        child: Icon(Icons.mic_rounded,color: Colors.white,),
                      ),
                      CircleAvatar(
                        backgroundColor: Color.fromRGBO(255, 76, 94, 1),
                        radius: 30,
                        child: Image.asset("assets/Call Missed.png"),
                      ),
                    ],
                  ),
                ),

              ],
            ),
          ),
          Positioned(
            right:20 ,
            top: 70,
            child: SizedBox(
              child: Image.asset("assets/My Camera.png"),
            ),
          )

        ],
      ),
    );
  }
}
