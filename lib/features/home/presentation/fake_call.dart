import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class FakeCallScreen extends StatefulWidget {
  const FakeCallScreen({super.key});

  @override
  State<FakeCallScreen> createState() => _FakeCallScreenState();
}

class _FakeCallScreenState extends State<FakeCallScreen> {
  final AudioPlayer _player = AudioPlayer();

  @override
  void initState() {
    super.initState();
    _playRingtone();
  }

  Future<void> _playRingtone() async {
    await _player.setReleaseMode(ReleaseMode.loop);
    await _player.play(AssetSource('ringtone.mp3')); // place ringtone.mp3 in assets
  }

  void _stopRingtone() {
    _player.stop();
  }

  @override
  void dispose() {
    _stopRingtone();
    super.dispose();
  }

  void _onAccept() {
    _stopRingtone();
    Navigator.of(context).pop();
  }

  void _onDecline() {
    _stopRingtone();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('assets/woman_avatar.png'), // change as needed
            ),
            const SizedBox(height: 20),
            const Text(
              'Mom Calling...',
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildActionButton(
                  icon: Icons.call_end,
                  color: Colors.red,
                  onTap: _onDecline,
                ),
                _buildActionButton(
                  icon: Icons.call,
                  color: Colors.green,
                  onTap: _onAccept,
                ),
              ],
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return FloatingActionButton(
      backgroundColor: color,
      onPressed: onTap,
      child: Icon(icon, size: 30),
    );
  }
}
