
import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class WebSocketService {
  final String _url = 'ws://192.168.1.201:8080';
  WebSocketChannel? _channel;
  StreamController<dynamic> _messageController = StreamController<dynamic>.broadcast();
  StreamSubscription? _channelSubscription;

  Stream<dynamic> get messages => _messageController.stream;

  bool _isConnected = false;
  bool get isConnected => _isConnected;

  Future<bool> connect() async {
    if (_isConnected && _channel != null) {
      if (kDebugMode) {
        print('WebSocketService: Already connected.');
      }
      return true;
    }
    try {
      if (kDebugMode) {
        print('WebSocketService: Trying to connect to $_url...');
      }
      _channel = IOWebSocketChannel.connect(Uri.parse(_url));
      _isConnected = true;
      _channelSubscription?.cancel();

      _channelSubscription = _channel!.stream.listen(
            (message) {
          debugPrint("\n✅ [GATEWAY RECEIVED]: $message");
          try {
            final decodedMessage = jsonDecode(message);
            _messageController.add(decodedMessage);
          } catch (e) {
            if (kDebugMode) {
              print('WebSocketService: JSON decode error: $e. Raw message: $message');
            }
            _messageController.add({'type': 'decode_error', 'data': message, 'error': e.toString()});
          }
        },
        onDone: () {
          if (kDebugMode) {
            print('WebSocketService: Connection closed by server (onDone).');
          }
          _isConnected = false;
          _messageController.add({'type': 'disconnected', 'reason': 'server_closed'});
        },
        onError: (error) {
          if (kDebugMode) {
            print('WebSocketService: Connection error (onError): $error');
          }
          _isConnected = false;
          _messageController.add({'type': 'error', 'details': error.toString()});
        },
      );

      await Future.delayed(const Duration(milliseconds: 500));
      return _isConnected;
    } catch (e) {
      if (kDebugMode) {
        print('WebSocketService: Connection creation error: $e');
      }
      _isConnected = false;
      _messageController.add({'type': 'error', 'details': 'Connection failed: $e'});
      return false;
    }
  }

  void sendMessage(Map<String, dynamic> message) {
    if (_channel != null && _isConnected) {
      final jsonMessage = jsonEncode(message);
      debugPrint("🚀 [GATEWAY SENDING]: $jsonMessage");
      _channel!.sink.add(jsonMessage);
    } else {
      if (kDebugMode) {
        print('WebSocketService: Cannot send message, not connected.');
      }
    }
  }

  void joinMatch({
    required String matchOptionId,
    required String userId,
    required String userName,
    required double bettingAmount,
    required int numberOfPlayers,
  }) {
    final message = {
      'type': 'join',
      'data': {
        "roomName": "ludo_room",
        "name": userName,
        "playerCount": numberOfPlayers,
        "matchOptionId": matchOptionId,
        "uniqueId": userId,
        'useBonus': true
      }
    };
    sendMessage(message);
  }

  void joinGame({
    required String userId,
    required String userName,
  }) {
    final message = {
      'type': 'join_game',
      'data': {
        "uniqueId": userId,
        "name": userName,
      }
    };
    if (kDebugMode) {
      print('WebSocketService: Sending join_game request with uniqueId: $userId, name: $userName');
    }
    sendMessage(message);
  }

  void cancelMatchmaking(String matchOptionId, String userId) {
    sendMessage({
      'type': 'exit',
      'data': {
        "type": "exit"
      }
    });
  }

  void rollDice() {
    sendMessage({'type': 'roll'});
  }

  void movePawn(int pawnIndex) {
    sendMessage({
      'type': 'move',
      'data': {'pawnIndex': pawnIndex}
    });
  }

  void dispose() {
    if (kDebugMode) {
      print('WebSocketService: Disposing...');
    }
    _channelSubscription?.cancel();
    _channel?.sink.close();
    _isConnected = false;
  }
}