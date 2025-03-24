import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:web_socket_channel/status.dart' as status;

class LoginScreen extends StatefulWidget {
  //static const routeName = 'LoginScreen';

  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late WebSocketChannel channel;
  String receivedMessage = '';
  bool _isConnected = false;
  Timer? _reconnectTimer;

  @override
  void initState() {
    super.initState();
    channel = WebSocketChannel.connect(
      Uri.parse('wss://more4u.cemex.com.eg/WebSocketAPi/ws'),
    );
  }


  /// Handle WebSocket disconnection
  void _handleDisconnect() {
    _isConnected = false;
    _scheduleReconnect();
  }

  /// Schedule reconnection attempt every 5 seconds
  void _scheduleReconnect() {
    if (_reconnectTimer == null || !_reconnectTimer!.isActive) {
      print('Attempting to reconnect in 5 seconds...');
      receivedMessage='Attempting to reconnect in 5 seconds...';
      _reconnectTimer = Timer(const Duration(seconds: 5), () {
        if (!_isConnected) {
          channel = WebSocketChannel.connect(
            Uri.parse('wss://more4u.cemex.com.eg/WebSocketAPi/ws'),
          );
          setState(() {}); // Update UI to use the new stream
        }
      });
    }
  }

  @override
  void dispose() {
    channel.sink.close();
    _reconnectTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('WebSocket Demo'),
      ),
      body: StreamBuilder(
        stream: channel.stream,
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            _handleDisconnect();
            return Center(
              child: Text(
                'Disconnected: $receivedMessage',
                style: TextStyle(color: Colors.red, fontSize: 18),
              ),
            );
          } else if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if (snapshot.hasError) {
            _handleDisconnect();
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
                style: const TextStyle(color: Colors.red, fontSize: 18),
              ),
            );
          } else if (snapshot.hasData) {
            _isConnected = true;
            return Center(
              child: Text(
                snapshot.data.toString(),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 20),
              ),
            );
          } else {
            _handleDisconnect();
            return Center(
              child: Text(
                'No data received',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
            );
          }
        },
      ),
    );
  }
}
