abstract class ConfirmConvertTripStates {}

class InitialConfirmConvertTripState extends ConfirmConvertTripStates{}

class ConfirmConvertTripLoading extends ConfirmConvertTripStates{}

class ConfirmConvertTripSuccess extends ConfirmConvertTripStates{}

class ConfirmConvertTripFail extends ConfirmConvertTripStates{
  final String? message;

  ConfirmConvertTripFail(this.message);
}