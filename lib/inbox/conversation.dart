import 'package:doctor_app/inbox/videocall.dart';
import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  TextEditingController controller = TextEditingController();
  bool hasText = false;
  @override
  void initState() {
    super.initState();
    controller.addListener(() {
      setState(() {
        hasText = controller.text.trim().isNotEmpty;
      });
    });
  }
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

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
        title: Column(
          children: [
            Text("Dr. Randy Wigham",
                style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                     fontSize: 16 ),
            
               ),
            Text("Online ",
                style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.w400,
                    fontSize: 16
                ))
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (_)=>VideocallScreen() ));
                },
                child: Image.asset("assets/conversation_videocall.png")),
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
                itemBuilder: (context,int index){
                  return message("Hi my name is fatma");

            }),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    showCursor: true,
                    cursorColor: Colors.grey,
                    keyboardAppearance:Brightness.light ,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.emoji_emotions_outlined,color: Colors.grey,),
                      suffixIcon: SizedBox(
                        width: 80,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            spacing:10 ,
                            children: [
                              GestureDetector(
                                onTap: (){
                                  showModalBottomSheet(
                                    backgroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.vertical(
                                              top: Radius.circular(24)
                                          )
                                      ),
                                      context: context,
                                      builder: (context){
                                        return SizedBox(
                                          height: MediaQuery.of(context).size.height*0.2,
                                          child: Row(mainAxisAlignment: MainAxisAlignment.center,
                                            spacing:36,
                                            children: [
                                              Image.asset("assets/Camera.png"),//camera
                                              Image.asset("assets/Document.png"),
                                            Image.asset("assets/Attach files.png"),
                                            ],
                                          ),
                                        );
                                      });
                                },
                                  child: Image.asset("assets/attach.png")),
                              Icon(Icons.camera_alt,color: Colors.grey,)
                            ],
                          ),),
                      ),
                      hintText: "Type a message ... ",
                      hintStyle: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                        fontWeight: FontWeight.w400
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(
                          color: Colors.black12
                        )
                      ),
                      focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(
                          color: Colors.black12
                        )
                      )
                    ),
                  ),
                ),
                SizedBox(width: 10),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: CircleAvatar(
                      backgroundColor: Color.fromRGBO(36, 124, 255, 1),
                      radius: 25,
                      child: hasText ?
                      Image.asset("assets/send-2.png",scale: 0.9,):Icon(Icons.mic_outlined,color: Colors.white,)),
                )
              ],
            ),
          )
          
        ],
      ),

    );
  }
Widget message(String message){
    DateTime time = DateTime.now();
    return Column(
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: Container(
            padding: EdgeInsets.only(left: 8,right: 8),
            margin: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Color.fromRGBO(36, 124, 255, 1),
              borderRadius: BorderRadius.only(
                topLeft:Radius.circular(16),
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              )
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(message ,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w400
              ),),
            ),
          ),
        ),
        Align(
        alignment: Alignment.centerRight,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text("${time.hour.toString()}:${time.minute.toString()}",

            style: TextStyle(
              color: Colors.grey,
              fontSize: 12 ,
              fontWeight: FontWeight.w400
            ),),
          ),
        ),
      ],
    );
}
}