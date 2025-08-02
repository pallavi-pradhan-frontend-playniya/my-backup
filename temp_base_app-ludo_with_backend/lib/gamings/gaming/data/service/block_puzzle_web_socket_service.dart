import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class WebSocketService {
  static final WebSocketService instance = WebSocketService();
  final String _url = 'ws://192.168.1.201:8088';
  WebSocketChannel? _channel;
  final StreamController<dynamic> _messageController =
  StreamController<dynamic>.broadcast();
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
              print(
                'WebSocketService: JSON decode error: $e. Raw message: $message',
              );
            }
            _messageController.add({
              'type': 'decode_error',
              'data': message,
              'error': e.toString(),
            });
          }
        },
        onDone: () {
          if (kDebugMode) {
            print('WebSocketService: Connection closed by server (onDone).');
          }
          _isConnected = false;
          _messageController.add({
            'type': 'disconnected',
            'reason': 'server_closed',
          });
        },
        onError: (error) {
          if (kDebugMode) {
            print('WebSocketService: Connection error (onError): $error');
          }
          _isConnected = false;
          _messageController.add({
            'type': 'error',
            'details': error.toString(),
          });
        },
      );

      await Future.delayed(const Duration(milliseconds: 500));
      return _isConnected;
    } catch (e) {
      if (kDebugMode) {
        print('WebSocketService: Connection creation error: $e');
      }
      _isConnected = false;
      _messageController.add({
        'type': 'error',
        'details': 'Connection failed: $e',
      });
      return false;
    }
  }

  void sendMessage(Map<String, dynamic> message) {
    if (_channel != null && _isConnected) {
      final jsonMessage = jsonEncode(message);
      debugPrint("🚀🔴🔴🔴🔴 [GATEWAY SENDING]: $jsonMessage");
      _channel!.sink.add(jsonMessage);
    } else {
      if (kDebugMode) {
        print('WebSocketService: Cannot send message, not connected.');
      }
    }
  }

  //? match making
  void joinMatch({
     required String matchOptionId,
      required String userName,
     //required String userId,
    required String uniqueId,
    // required double bettingAmount,
    // required int numberOfPlayers,
  }) {
    final message = {
      'type': 'join_room',
      "data": {
        "uniqueId": uniqueId,
        "name": userName,
        "matchOptionId": matchOptionId,
        "useBonus": true,
        "isPrivate": false,
      },
    };
    sendMessage(message);
  }

  void joinGame({
    required String uniqueId,
    required String matchOptionId,
    required bool useBonus,
  }) {
    final message = {
      "type": "join_game",
      "data": {
        "uniqueId": uniqueId,
        "matchOptionId":  "matchOptionId",
        "useBonus": true,
      },
    };
    // if (kDebugMode) {
    //   print(
    //     'WebSocketService: Sending join_game request with uniqueId: $uniqueId, matchOptionId: $matchOptionId',
    //   );
    // }

    print(
      'WebSocketService: Sending join_game request with uniqueId: $uniqueId, matchOptionId: $matchOptionId',
    );
    sendMessage(message);
  }

  void cancelMatchmaking(String matchOptionId, String userId) {
    sendMessage({
      'type': 'exit',
      'data': {"type": "exit"},
    });
  }

  void placePiece(int index, int x, int y) {
    //! first we need to check if the place can be used to place the block OR this can be hanlded by the backend
    sendMessage({
      "type": "place_piece",
      "data": {"index": index, "x": x, "y": y},
    });
  }

  void reMatch() {
    sendMessage({'type': 'rematch_request'});
  }

  void dispose() {
    if (kDebugMode) {
      print('WebSocketService: Disposing...');
    }
    print('WebSocketService: Disposing...');
    _channelSubscription?.cancel();
    _channel?.sink.close();
    _isConnected = false;
  }
}
// is code me ham jo sheardpreferance me store kiye hai us ko hme( userUniqueId = prefs.getString('currentUserUniqueId');, gameId = prefs.getString('currentGameId');,userName = prefs.getString('currentUserName');,useBonusFromPrefs = prefs.getBool('currentUseBonus');,  gameName = prefs.getString('currentGameName');,)
// ye data jo store kiye hai us ko hme (TetrisblockPuzzlematchmakingScreen par (    WebSocketService.instance.joinMatch(
//         uniqueId: uniqueId!,
//         matchOptionId: matchOptionId!,
//         userName: gameName!
//     );))
// ( BlockPuzzleGameScreen screen par (String uniqueId = "1749548110768";)) yaha send karna hai
// SplashScreen1 par hamko (   (_, __, ___) => BlockPuzzleGameScreen(
//                     matchOptionId: "686cbdbdfe5d3cce810c47c5",
//                     userUniqueId: "1751980121540",
//                     useBonus: true,
//                   ),) yaha send karna hai (pleass give me all code proper work ke sath )