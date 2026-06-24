import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

import 'Model/specialization_model.dart';
import 'logic/speciality/bloc.dart';
import 'logic/speciality/states.dart';

class DoctorSpeciality extends StatefulWidget {
  const DoctorSpeciality({super.key});

  @override
  State<DoctorSpeciality> createState() => _DoctorSpecialityState();
}

class _DoctorSpecialityState extends State<DoctorSpeciality> {
  List<String> photos=[
    "assets/Man Doctor Europe 1.png",
    "assets/Frame.png",
    "assets/Iamge.png",
    "assets/Kidneys 1.png",
    "assets/Frame(1).png",
    "assets/Frame(2).png",
    "assets/Frame(3).png",
    "assets/Frame(4).png",
    "assets/Frame(5).png",
    "assets/Brain 1.png",
    "assets/Frame(6).png",
    "assets/Frame(7).png"
  ];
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
          title: Text("Doctor Speciality",
            style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
                fontSize: 18
            ),),
        ),
        body: BlocBuilder<SpecialityBloc, SpecialitiesStates>(
  builder: (context, state) {
    if(state is SpecialityLoadingState){
      return Center(child: Lottie.asset("assets/animation/Trail loading.json" ,width: 150,
        height: 150,),);
    }
    if(state is SpecialitySuccessState){
      final List<SpecializationModel> spec = state.speciality.data;
      return GridView.builder(
        shrinkWrap: true,
        //physics: NeverScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20),
        itemCount: spec.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 32,
          crossAxisSpacing: 20,
          childAspectRatio: 0.75,
        ),
        itemBuilder: (BuildContext context, int index) {

          return Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              SizedBox(height: 42),

              CircleAvatar(
                maxRadius: 35,
                backgroundColor: Color.fromRGBO(244, 248, 255, 1),
                child: Image.asset(
                  photos[index],
                  scale: 0.9,
                ),
              ),

              SizedBox(height: 8),

              Text(
                spec[index].name!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          );
        },

      );
    }
    if(state is SpecialityErrorState){
      return Center(
        child: Text(state.message,
          style: TextStyle(
              color: Colors.red
          ),),
      );
    }
    return Center(child: Lottie.asset("assets/animation/Trail loading.json" ,width: 150,
      height: 150,),);

  },
),
    );
  }
}
