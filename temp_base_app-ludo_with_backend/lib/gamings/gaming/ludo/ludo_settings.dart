
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/service/ludo_web_socket_service.dart';

class SettingsPopup extends StatefulWidget {
  final String matchOptionId;
  final String userUniqueId;
  final WebSocketService webSocketService;

  const SettingsPopup({
    super.key,
    required this.matchOptionId,
    required this.userUniqueId,
    required this.webSocketService,
  });

  @override
  State<SettingsPopup> createState() => _SettingsPopupState();
}

class _SettingsPopupState extends State<SettingsPopup> {
  bool gameMusic = false;
  bool gameSound = false;
  bool messageSound = false;
  bool vibrations = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  // Load settings from SharedPreferences
  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      gameMusic = prefs.getBool('gameMusic') ?? false;
      gameSound = prefs.getBool('gameSound') ?? false;
      messageSound = prefs.getBool('messageSound') ?? false;
      vibrations = prefs.getBool('vibrations') ?? true;
    });
  }

  // Save settings to SharedPreferences
  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('gameMusic', gameMusic);
    await prefs.setBool('gameSound', gameSound);
    await prefs.setBool('messageSound', messageSound);
    await prefs.setBool('vibrations', vibrations);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Material( // ✅ This is required for Switch to work
        borderRadius: BorderRadius.circular(20),
        color: Colors.transparent,
        child: Container(
          width: 280,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Colors.green, Colors.blue, Colors.yellow],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            padding: const EdgeInsets.fromLTRB(20, 30, 20, 20),
            decoration: BoxDecoration(
              color: const Color(0xFFC38C8C), // Gray background
              borderRadius: BorderRadius.circular(18),
            ),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildOptionRow("Game Music", gameMusic, (val) {
                      setState(() => gameMusic = val);
                      _saveSettings();
                    }),
                    _buildOptionRow("Game Sound", gameSound, (val) {
                      setState(() => gameSound = val);
                      _saveSettings();
                    }),
                    _buildOptionRow("Message Sound", messageSound, (val) {
                      setState(() => messageSound = val);
                      _saveSettings();
                    }),
                    _buildOptionRow("Vibrations", vibrations, (val) {
                      setState(() => vibrations = val);
                      _saveSettings();
                    }),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () async {
                        final shouldExit = await showDialog<bool>(
                          context: context,
                          barrierDismissible: false,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              title: const Text("Confirm Exit"),
                              content: const Text("Are you sure you want to exit the game?"),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.of(context).pop(false); // User chose "No"
                                  },
                                  child: const Text("No"),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.of(context).pop(true); // User chose "Yes"
                                  },
                                  child: const Text("Yes"),
                                ),
                              ],
                            );
                          },
                        );

                        // Handle user's choice
                        if (shouldExit == true) {
                          widget.webSocketService.cancelMatchmaking(
                            widget.matchOptionId,
                            widget.userUniqueId,
                          );

                          // Navigate to GamesListScreen (replace with your actual route name)
                          Navigator.of(context).pushNamedAndRemoveUntil(
                            '/gamesList', // ✅ replace with your correct route
                                (Route<dynamic> route) => false,
                          );
                        } else {
                          Navigator.of(context).pop(); // Just close the settings popup
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 40),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        "Exit Game",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    )
                  ],
                ),
                Positioned(
                  top: -35,
                  right: -30,
                  child: GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      width: 35,
                      height: 35,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.close, size: 25, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOptionRow(String label, bool value, Function(bool) onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [Colors.yellow, Colors.green, Colors.cyan],
            ).createShader(bounds),
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          Row(
            children: [
              Text(
                value ? "ON" : "OFF",
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 4),
              Switch(
                value: value,
                onChanged: onChanged,
                activeColor: Colors.cyan,
                inactiveThumbColor: Colors.white,
                inactiveTrackColor: Colors.black26,
              ),
            ],
          )
        ],
      ),
    );
  }
}