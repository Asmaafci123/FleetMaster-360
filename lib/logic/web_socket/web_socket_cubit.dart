import 'dart:async';
import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/logic/web_socket/web_socket_state.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class WebSocketCubit extends Cubit<WebSocketState> {
  late WebSocketChannel _channel;
  bool _isConnected = false;
  Timer? _reconnectTimer;
  int retryCount = 0;
  final int maxRetries = 5;
  WebSocketCubit() : super(WebSocketInitial());

  void connect() async {
    if (retryCount < maxRetries)  {
      retryCount++;
      try {
        _channel = WebSocketChannel.connect(
            Uri.parse('wss://more4u.cemex.com.eg/WebSocketPerUser?userId=user1'));
        _isConnected = true;
        final acknowledgment ={ 'type': 'ack', 'status': 'received' };
        _channel.stream.listen(
              (message) {
          //  emit(WebSocketMessageReceived(message));
         //   _channel.sink.add(jsonEncode(acknowledgment));
          },
          onError: (error) {
            emit(WebSocketError(error.toString()));
          //  _scheduleReconnect();
          },
          onDone: () {
            emit(WebSocketDisconnected());
          //  _scheduleReconnect();
          },
        );
        emit(WebSocketConnected());
      } catch (e) {
        emit(WebSocketError(e.toString()));
      }
    }
    else {
      emit(WebSocketDisconnected());
    }
  }


  void _scheduleReconnect() {
    int backoffDuration = retryCount * 2;
    _reconnectTimer = Timer(Duration(seconds: backoffDuration), () {
      connect();
    });
  }

  void disconnect() async {
    if (_isConnected) {
      await _channel.sink.close();
      _isConnected = false;
      emit(WebSocketDisconnected());
    }
  }

  void sendMessage(String message) {
    if (_isConnected) {
      _channel.sink.add(message);
    }
  }

  @override
  Future<void> close() async {
    await _channel.sink.close();
    return super.close();
  }
}
