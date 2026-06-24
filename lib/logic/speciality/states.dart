import '../../Model/specialization_model.dart';

abstract class SpecialitiesStates{}

class SpecialityInitialState extends SpecialitiesStates{}

class SpecialityLoadingState extends SpecialitiesStates{}

class SpecialitySuccessState extends SpecialitiesStates{
  final SpecializationsResponse speciality;

  SpecialitySuccessState(this.speciality);

}

class SpecialityErrorState extends SpecialitiesStates{
  final String message;

  SpecialityErrorState(this.message);

}