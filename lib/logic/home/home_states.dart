abstract class HomeStates {}

class InitialHomeState extends HomeStates{}

class GetTripsLoading extends HomeStates{}

class GetTripsSuccess extends HomeStates{}

class GetTripsFail extends HomeStates{
  final String? message;

  GetTripsFail(this.message);
}