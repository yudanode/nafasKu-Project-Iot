import 'dart:async';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';

/// Tombol mulai/hentikan sesi pengukuran dengan timer.
class SessionButton extends StatefulWidget {
  const SessionButton({super.key});

  @override
  State<SessionButton> createState() => _SessionButtonState();
}

class _SessionButtonState extends State<SessionButton> {
  bool _isSessionActive = false;
  int _secondsElapsed = 0;
  Timer? _timer;

  void _toggleSession() {
    setState(() {
      _isSessionActive = !_isSessionActive;
      if (_isSessionActive) {
        _secondsElapsed = 0;
        _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
          setState(() {
            _secondsElapsed++;
          });
        });
      } else {
        _timer?.cancel();
        _timer = null;
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatDuration(int totalSeconds) {
    final minutes = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed: _toggleSession,
        style: ElevatedButton.styleFrom(
          backgroundColor: _isSessionActive ? const Color(0xFF0F766E) : AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _isSessionActive ? Icons.stop_rounded : Icons.play_arrow_rounded,
              size: 24,
              color: Colors.white,
            ),
            const SizedBox(width: 8),
            Text(
              _isSessionActive
                  ? 'Hentikan sesi (${_formatDuration(_secondsElapsed)})'
                  : 'Mulai sesi',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
