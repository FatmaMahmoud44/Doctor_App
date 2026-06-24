abstract class StoreAppointmentEvents{}

class BookAppointment extends StoreAppointmentEvents{
  final int doctorId;
  final String startTime;
  final String notes;

  BookAppointment({required this.doctorId, required this.notes,  required this.startTime});

}