import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  bool isSearching = false;
  int chooseIndex = -1;
  List<String> languages = ["Arab","English","France","Ghana","Indonesia","India","Italia","Japan","Russia"];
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
        title: Text("Language",
          style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 18
          ),),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              SizedBox(height: 32,),
              SizedBox(
                height:46 ,width: 343,
                child: SearchBar(
                 // controller: searchController,
                  onChanged: (value) {
                    setState(() {
                      isSearching = value.trim().isNotEmpty;
                    });
                  },
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  backgroundColor: WidgetStatePropertyAll(
                    Color.fromRGBO(242, 244, 247, 1),
                  ),

                  leading: Icon(Icons.search,color:Colors.grey,),
                  hintText: "Search ",
                  hintStyle: WidgetStatePropertyAll(
                      TextStyle(
                        color:Colors.grey,
                      )),
                ),
              ),
              SizedBox(height: 26,),

              SizedBox(
                height: 580,
                  child: ListView.builder(
                    itemCount: languages.length,
                      itemBuilder: (context, int index){
                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: buildOption(languages[index], index),
                        ),
                        Divider(color: Color.fromRGBO(242, 244, 247, 1),thickness: 2,),
                      ],
                    );
                  }),
                ),
              GestureDetector(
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
                    child: Text("Save",
                      style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.w600),),
                  ),

                ),
              ),




            ],
          ),
        ),
      ),
    );
  }
  Widget buildOption (String title ,int index){
    bool _isselected = chooseIndex == index;
    return InkWell(
      onTap: (){
        setState(() {
          chooseIndex = index;
        });
      },
      child:Padding(
        padding: const EdgeInsets.all(5),
        child: Row(
          children: [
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
        ),
      ) ,
    );

  }
}
