import 'package:audioplayers/audioplayers.dart';
import 'package:vibration/vibration.dart';

/// Handles all sound effects and haptic feedback for the app.
/// Sound files must exist at assets/sounds/ (scan.mp3, success.mp3, error.mp3).
class AudioService {
  static final AudioPlayer _player = AudioPlayer();

  // ── Sound effects ──────────────────────────────────────────────────────────

  static Future<void> playScanSound(bool enabled) async {
    if (!enabled) return;
    try {
      await _player.stop();
      await _player.play(AssetSource('sounds/scan.mp3'));
    } catch (_) {}
  }

  static Future<void> playSuccessSound(bool enabled) async {
    if (!enabled) return;
    try {
      await _player.stop();
      await _player.play(AssetSource('sounds/success.mp3'));
    } catch (_) {}
  }

  static Future<void> playErrorSound(bool enabled) async {
    if (!enabled) return;
    try {
      await _player.stop();
      await _player.play(AssetSource('sounds/error.mp3'));
    } catch (_) {}
  }

  // ── Haptic feedback ────────────────────────────────────────────────────────

  static Future<void> vibrateOnSuccess(bool enabled) async {
    if (!enabled) return;
    try {
      final hasVibrator = await Vibration.hasVibrator() ?? false;
      if (hasVibrator) {
        await Vibration.vibrate(duration: 200, amplitude: 128);
      }
    } catch (_) {}
  }

  static Future<void> vibrateOnScan(bool enabled) async {
    if (!enabled) return;
    try {
      final hasVibrator = await Vibration.hasVibrator() ?? false;
      if (hasVibrator) {
        await Vibration.vibrate(pattern: [0, 100, 50, 100]);
      }
    } catch (_) {}
  }

  static Future<void> vibrateOnError(bool enabled) async {
    if (!enabled) return;
    try {
      final hasVibrator = await Vibration.hasVibrator() ?? false;
      if (hasVibrator) {
        await Vibration.vibrate(pattern: [0, 50, 50, 50, 50, 50]);
      }
    } catch (_) {}
  }

  static void dispose() {
    _player.dispose();
  }
}