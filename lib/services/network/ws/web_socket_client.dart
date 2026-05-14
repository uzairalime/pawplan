import 'dart:async';
import 'dart:convert';

import 'package:pawplan/data/store/key_value_storage.dart';
import 'package:pawplan/utils/log.dart';
import 'package:rxdart/rxdart.dart';
import 'package:rxdart/subjects.dart';
import 'package:web_socket_client/web_socket_client.dart';

class WebSocketClient {
  WebSocket? socket;
  final String _url;

  final BehaviorSubject<bool> connectionStatus = BehaviorSubject<bool>.seeded(
    false,
  );

  StreamSubscription<ConnectionState>? _connectionSubscription;
  StreamSubscription<dynamic>? _messageSubscription;

  final KeyValueStorage _keyValueStorage = KeyValueStorage();

  WebSocketClient(this._url);

  Future<void> connect() async {
    await disconnect();
    final uri = Uri.parse(_url);
    socket = WebSocket(uri);

    _connectionSubscription = socket!.connection.listen((state) {
      if (state is Connected || state is Reconnected) {
        if (connectionStatus.value != true) {
          connectionStatus.add(true);
          Log.info('WebSocket Connected');
          _sendInitMessage();
        }
      } else if (state is Connecting) {
        Log.info('WebSocket Connecting...');
        connectionStatus.add(false);
      } else if (state is Reconnecting) {
        Log.info('WebSocket Reconnecting...');
        connectionStatus.add(false);
      } else if (state is Disconnecting || state is Disconnected) {
        Log.info('WebSocket Disconnected');
        connectionStatus.add(false);
      }
    });

    _messageSubscription = socket!.messages.listen(
      (data) {
        onData(data);
      },
      onError: (error) {
        Log.error('WebSocket Error: $error');
      },
      onDone: () {
        Log.info('WebSocket Connection Closed');
      },
    );
  }

  void _sendInitMessage() {
    final message = {'authToken': getAuthToken(), 'action': 'init'};
    final messageJson = jsonEncode(message);
    socket!.send(messageJson);
  }

  void onData(dynamic data) {
    Log.info('Received data: $data');
  }

  Future<void> disconnect() async {
    await _connectionSubscription?.cancel();
    await _messageSubscription?.cancel();
    socket?.close();
    connectionStatus.add(false);
  }

  String getAuthToken() {
    return _keyValueStorage.retrieveString(StorageKeys.accessToken) ?? '';
  }
}
