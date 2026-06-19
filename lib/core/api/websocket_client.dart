import 'dart:async';
import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../config/app_config.dart';

class WebSocketClient {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  WebSocketChannel? _channel;
  Timer? _heartbeatTimer;
  Timer? _reconnectTimer;
  bool _disposed = false;
  int _reconnectAttempts = 0;
  static const int _maxReconnectDelay = 30;

  final StreamController<dynamic> _messageController =
      StreamController<dynamic>.broadcast();
  Stream<dynamic> get messages => _messageController.stream;

  Future<void> connect() async {
    if (_disposed) return;

    final token = await _storage.read(key: 'access_token');
    if (token == null) return;

    try {
      _channel?.sink.close();
      _channel = WebSocketChannel.connect(
        Uri.parse('${AppConfig.wsUrl}?token=$token'),
      );

      unawaited(_channel!.ready.then((_) {
        _reconnectAttempts = 0;
        _startHeartbeat();
      }).catchError((_) {}));

      _channel!.stream.listen(
        (rawMessage) {
          try {
            final parsed = jsonDecode(rawMessage as String);
            _messageController.add(parsed);
          } catch (_) {
            _messageController.add(rawMessage);
          }
        },
        onError: (error) {
          _messageController.add({'type': 'error', 'message': error.toString()});
          _scheduleReconnect();
        },
        onDone: () {
          _scheduleReconnect();
        },
      );
    } catch (e) {
      _messageController.add({'type': 'error', 'message': e.toString()});
      _scheduleReconnect();
    }
  }

  void _startHeartbeat() {
    _heartbeatTimer?.cancel();
    _heartbeatTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      send({'type': 'ping'});
    });
  }

  void _scheduleReconnect() {
    if (_disposed) return;
    _heartbeatTimer?.cancel();
    _reconnectTimer?.cancel();

    final delay = (_reconnectAttempts < 6)
        ? (1 << _reconnectAttempts)
        : _maxReconnectDelay;
    _reconnectAttempts++;

    _reconnectTimer = Timer(Duration(seconds: delay), connect);
  }

  void send(dynamic message) {
    if (_channel != null) {
      final data = message is String ? message : jsonEncode(message);
      _channel!.sink.add(data);
    }
  }

  void dispose() {
    _disposed = true;
    _heartbeatTimer?.cancel();
    _reconnectTimer?.cancel();
    _channel?.sink.close();
    _messageController.close();
  }
}
