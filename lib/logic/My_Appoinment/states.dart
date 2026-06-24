import '../../Model/Appoinments_model.dart';

abstract class MyAppointmentsStates{}

class MyAppointmentsInitialState extends  MyAppointmentsStates{}

class MyAppointmentsLoadingState  extends  MyAppointmentsStates{}

class MyAppointmentsSuccessState  extends  MyAppointmentsStates{
  final List<AppointmentModel> appointments ;

  MyAppointmentsSuccessState(this.appointments);
}

class MyAppointmentsErrorState  extends  MyAppointmentsStates{
  final String message;

  MyAppointmentsErrorState(this.message);

}