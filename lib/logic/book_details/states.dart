import '../../Model/store_appointment.dart';

abstract class StoreAppointmentStates{}

class StoreAppointmentInitialState extends StoreAppointmentStates{}

class StoreAppointmentLoadingState extends StoreAppointmentStates{}

class StoreAppointmentSuccessState extends StoreAppointmentStates{
  final StoreAppointmentModel storeAppointment;

  StoreAppointmentSuccessState(this.storeAppointment);
}

class StoreAppointmentErrorState extends StoreAppointmentStates{
  final String message;

  StoreAppointmentErrorState(this.message);
}