
abstract class WebSocketState {}

class WebSocketInitial extends WebSocketState {}

class WebSocketConnected extends WebSocketState {}

class WebSocketDisconnected extends WebSocketState {}

class WebSocketError extends WebSocketState {
  final String error;

  WebSocketError(this.error);
}
class WebSocketMessageReceived extends WebSocketState {
  final String message;

  WebSocketMessageReceived(this.message);
}