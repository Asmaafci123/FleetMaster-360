import 'dart:async';
import 'package:web_socket_channel/web_socket_channel.dart';

class WebSocketService {
  static final WebSocketService _instance = WebSocketService._internal();
  factory WebSocketService() => _instance;

  late WebSocketChannel _channel;
  bool _isConnected = false;
  Timer? _reconnectTimer;
  int retryCount = 0;
  final int maxRetries = 5;

  WebSocketService._internal();

  WebSocketChannel get channel => _channel;

  // الاتصال
  Future<void> connect() async {
    if (_isConnected) return; // إذا كان الاتصال مفتوحًا بالفعل
    _attemptConnection();
  }

  void _attemptConnection()async {
     if (retryCount < maxRetries) {
          retryCount++;
          print('محاولة إعادة الاتصال #$retryCount');
          _channel = WebSocketChannel.connect(
            Uri.parse('wss://more4u.cemex.com.eg/WebSocketAPi/ws'),
          );
          _channel.stream.listen(
                (message) {
              print('Received: $message');
            },
            onError: (error) {
              print('Error: $error');
              _scheduleReconnect();
            },
            onDone: () {
              print('WebSocket closed');
              _scheduleReconnect();
            },
          );
        } else {
          print('لقد تجاوزت الحد الأقصى من المحاولات');
     }
  }

  void _scheduleReconnect() {
    int backoffDuration = retryCount * 2;
    _reconnectTimer = Timer(Duration(seconds: backoffDuration), () {
      _attemptConnection();
    });
  }


  void disconnect() {
    _channel.sink.close();
    retryCount = 0;
    _isConnected = false;
  }
}
