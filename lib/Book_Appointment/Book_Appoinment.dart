import 'package:dio/dio.dart';
import 'package:doctor_app/Book_Appointment/payment.dart';
import 'package:doctor_app/Book_Appointment/sumarry.dart';
import 'package:doctor_app/book_details.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

import '../Model/doctor_model.dart';
import '../Model/store_appointment.dart';
import '../logic/book_details/bloc.dart';
import '../logic/book_details/events.dart';
import '../logic/book_details/states.dart';
import 'date_time.dart';

class BookAppoinment extends StatefulWidget {
  final DateTime? selectedDate;
  final DoctorModel doctor;
  const BookAppoinment({ this.selectedDate, super.key, required this.doctor});

  @override
  State<BookAppoinment> createState() => _BookAppoinmentState();
}

class _BookAppoinmentState extends State<BookAppoinment> {
  DateTime? selectedDateTime;
  TextEditingController notesController = TextEditingController();
  int step = 1;

  @override
  void dispose() {
    notesController.dispose();
    super.dispose();
  }

  void _nextStep() {
    setState(() {
      if (step < 3) step++;
    });
  }



  @override
  Widget build(BuildContext context) {
    return BlocListener<StoreAppointmentBloc, StoreAppointmentStates>(
      listener: (context, state) {
        if (state is StoreAppointmentSuccessState) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => BlocProvider.value(
                value: context.read<StoreAppointmentBloc>(),
                child: BookDetails(
                  doctor: widget.doctor,
                  selectedDate: selectedDateTime,

                ),
              ),
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          leading: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Image.asset("assets/Button.png"),
          ),
          centerTitle: true,
          title: const Text(
            "Book Appointment",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 18,
            ),
          ),
        ),

        body: BlocBuilder<StoreAppointmentBloc, StoreAppointmentStates>(
          builder: (context, state) {
            if (state is StoreAppointmentLoadingState) {
              return Center(
                child: Lottie.asset(
                  "assets/animation/Trail loading.json",
                  width: 150,
                  height: 150,
                ),
              );
            }

            return Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  const SizedBox(height: 32),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            CircleAvatar(
                              maxRadius: 23,
                              backgroundColor:
                              step == 1 ? Colors.blue : Colors.green,
                              child: const Text(
                                "1",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                            Text(
                              "Date & Time",
                              style: TextStyle(
                                color: step == 1
                                    ? Colors.black
                                    : Colors.green,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Container(
                            width: 45,
                            height: 2,
                            color: step > 2
                                ? Colors.green
                                : Colors.black12,
                          ),
                        ),
                        Column(
                          children: [
                            CircleAvatar(
                              maxRadius: 23,
                              backgroundColor: step == 2
                                  ? Colors.blue
                                  : step > 2
                                  ? Colors.green
                                  : Colors.black12,
                              child: const Text(
                                "2",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                            Text(
                              "Payment",
                              style: TextStyle(
                                color: step == 2
                                    ? Colors.black
                                    : step > 3
                                    ? Colors.green
                                    : Colors.grey,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Container(
                            width: 45,
                            height: 2,
                            color: step > 3
                                ? Colors.green
                                : Colors.black12,
                          ),
                        ),
                        Column(
                          children: [
                            CircleAvatar(
                              maxRadius: 23,
                              backgroundColor:
                              step == 3 ? Colors.blue : Colors.black12,
                              child: const Text(
                                "3",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                            Text(
                              "Summary",
                              style: TextStyle(
                                color: step == 3
                                    ? Colors.black
                                    : Colors.grey,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          if (step == 1)
                            Date(
                              onDateSelected: (date) {
                                setState(() {
                                  selectedDateTime = date;
                                });
                              },
                            ),

                          if (step == 2) Payment(),
                          if (step > 2) Sumarry(doctor: widget.doctor,),
                        ],
                      ),
                    ),
                  ),


                  GestureDetector(
                    onTap: () {
                      if (step < 3) {
                        _nextStep();
                        return;
                      }

                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.white,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(24),
                          ),
                        ),
                        builder: (_) {
                          return SizedBox(
                            height: MediaQuery.of(context).size.height * 0.36,
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 29,),
                                  const Text(
                                    "Payment Info",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                    color: Colors.black),
                                  ),
                                  const SizedBox(height: 32),

                                  const Row(
                                    children: [
                                      Text("Subtotal",
                                        style: TextStyle(
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                            color: Colors.grey),
                                      ),
                                      Spacer(),
                                      Text("\$4694",
                                        style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 14,
                                            color: Colors.black),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),

                                  const Row(
                                    children: [
                                      Text("Tax",
                                        style: TextStyle(
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                            color: Colors.grey),
                                      ),
                                      Spacer(),
                                      Text("\$250",
                                        style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 14,
                                            color: Colors.black),),
                                    ],
                                  ),

                                  const SizedBox(height: 24),

                                  Row(
                                    children: [
                                      const Text(
                                        "Payment Total",
                                        style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 16,
                                            color: Colors.black
                                        ),
                                      ),
                                      const Spacer(),
                                      Text(
                                        "\$ ${widget.doctor.appointPrice}",
                                        style: const TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 16,
                                            color: Colors.black),
                                      ),
                                    ],
                                  ),

                                  const Spacer(),

                                  Center(
                                    child: GestureDetector(
                                      onTap: () {

                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) => BlocProvider.value(
                                              value: context.read<StoreAppointmentBloc>(),
                                              child: BookDetails(
                                                doctor: widget.doctor,
                                                selectedDate: selectedDateTime,
                                              ),
                                            ),
                                          ),
                                        );
                                        if (selectedDateTime == null) return;

                                        context.read<StoreAppointmentBloc>().add(
                                          BookAppointment(
                                            doctorId: widget.doctor.id,
                                            notes: notesController.text,
                                            startTime: selectedDateTime!.toIso8601String(),
                                          ),
                                        );
                                      },
                                      child: Padding(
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
                                              "Book Now",
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 16
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                    child: Container(
                      height: 52,
                      width: 327,
                      margin: const EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                        color:  Colors.blue,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Center(
                        child: Text(
                          "Continue",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _step(String n, String t, bool active, bool done) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor:
          active ? Colors.blue : (done ? Colors.green : Colors.grey),
          child: Text(n),
        ),
        Text(t),
      ],
    );
  }

  Widget _line() => Container(width: 40, height: 2, color: Colors.grey);
}