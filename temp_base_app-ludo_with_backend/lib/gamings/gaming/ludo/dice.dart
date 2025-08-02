import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart'; // HINT: Sound के लिए import किया गया
import '../data/service/ludo_web_socket_service.dart';

class AnimatedDiceWidget extends StatefulWidget {
  final WebSocketService webSocketService;
  const AnimatedDiceWidget({super.key, required this.webSocketService});

  @override
  State<AnimatedDiceWidget> createState() => _AnimatedDiceWidgetState();
}

class _AnimatedDiceWidgetState extends State<AnimatedDiceWidget> {
  bool isRolling = false;
  int diceValue = 1;
  final random = Random();
  final AudioPlayer audioPlayer = AudioPlayer(); // HINT: Sound player instance

  // HINT: Dice roll sound play करने के लिए method
  void _playDiceRollSound() async {
    try {
      await audioPlayer.play(AssetSource('sounds/roll_the_dice.mp3'));
    } catch (e) {
      print('Error playing dice roll sound: $e');
    }
  }

  void rollDice() {
    if (isRolling) return;

    // HINT: Dice roll करते समय sound play करना
    _playDiceRollSound();

    widget.webSocketService.sendMessage({"type":"roll"});
    setState(() {
      isRolling = true;
    });

    widget.webSocketService.messages.listen((message) {
      if(message['type'] == 'dice_result'){
        stopDice(message['data']['roll']);
      }
    });
  }

  void stopDice( result ){
    setState(() {
      diceValue = result;
      isRolling = false;
    });
  }

  @override
  void dispose() {
    audioPlayer.dispose(); // HINT: Memory leak avoid करने के लिए
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: rollDice,
      child: isRolling
          ? Image.asset(
        'assets/animation/dice_roll.gif',
        width: 48,
        height: 48,
        fit: BoxFit.contain,
      )
          : Image.asset(
        'assets/animation/dice_$diceValue.png',
        width: 48,
        height: 48,
        fit: BoxFit.contain,
      ),
    );
  }
}
// import 'dart:async';
// import 'dart:math';
// import 'package:flutter/material.dart';
// import './gamings/gaming/data/service/ludo_web_socket_service.dart';
//
// class AnimatedDiceWidget extends StatefulWidget {
//   final WebSocketService webSocketService;
//   const AnimatedDiceWidget({super.key, required this.webSocketService});
//
//   @override
//   State<AnimatedDiceWidget> createState() => _AnimatedDiceWidgetState();
// }
//
// class _AnimatedDiceWidgetState extends State<AnimatedDiceWidget> {
//   bool isRolling = false;
//   int diceValue = 1;
//   final random = Random();
//
//   void rollDice() {
//     if (isRolling) return;
//     widget.webSocketService.sendMessage({"type":"roll"});
//     setState(() {
//       isRolling = true;
//     });
//
//     widget.webSocketService.messages.listen((message) {
//       if(message['type'] == 'dice_result'){
//         stopDice(message['data']['roll']);
//       }
//     });
//   }
//
//   void stopDice( result ){
//     setState(() {
//       diceValue = result;
//       isRolling = false;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: rollDice,
//       child: isRolling
//           ? Image.asset(
//         'assets/animation/dice_roll.gif', // ✅ Show rolling animation
//         width: 48,
//         height: 48,
//         fit: BoxFit.contain,
//       )
//           : Image.asset(
//         'assets/animation/dice_$diceValue.png', // ✅ Show final dice face
//         width: 48,
//         height: 48,
//         fit: BoxFit.contain,
//       ),
//     );
//   }
// }
