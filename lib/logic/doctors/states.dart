import '../../Model/doctor_model.dart';

abstract class DoctorsStates{}

class DoctorInitialState extends DoctorsStates{}

class DoctorLoadingState extends DoctorsStates{}

class DoctorSuccessState extends DoctorsStates{
  final DoctorsResponse doctors;


  DoctorSuccessState(this.doctors);

}

class DoctorErrorState extends DoctorsStates{
  final String message;

  DoctorErrorState(this.message);

}