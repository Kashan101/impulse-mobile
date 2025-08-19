import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';

class SessionTrackingService {
  static final SessionTrackingService _instance = SessionTrackingService._internal();

  factory SessionTrackingService() => _instance;

  SessionTrackingService._internal();

  DateTime? _sessionStart;

  final Map<String, DateTime> _screenStartTimes = {};
  final Map<String, int> _screenDurations = {};

  Future<void> startSession() async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    _sessionStart = now;

    await prefs.setString('session_start', now.toIso8601String());

    final today = now.toIso8601String().substring(0, 10);
    final lastDate = prefs.getString('last_session_date');

    if (lastDate != today) {
      await prefs.setInt('daily_session_count', 1);
      await prefs.setString('last_session_date', today);
      await prefs.setInt('daily_total_duration', 0);
    } else {
      int count = prefs.getInt('daily_session_count') ?? 0;
      await prefs.setInt('daily_session_count', count + 1);
    }
  }

  Future<void> endSession() async {
    final prefs = await SharedPreferences.getInstance();
    if (_sessionStart == null) return;

    final now = DateTime.now();
    final duration = now.difference(_sessionStart!);
    final existing = prefs.getInt('daily_total_duration') ?? 0;

    await prefs.setInt('daily_total_duration', existing + duration.inSeconds);
    _sessionStart = null;
  }

  Future<Map<String, dynamic>> getTodayStats() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'count': prefs.getInt('daily_session_count') ?? 0,
      'duration': prefs.getInt('daily_total_duration') ?? 0,
    };
  }

  /// ✅ Start tracking time for a specific screen
  void startScreen(String screenName) async {
    final now = DateTime.now();
    _screenStartTimes[screenName] = now;

    final formattedStartTime = DateFormat('h:mm a, d-MMM-yyyy').format(now);
    print("🚀 [$screenName] started at $formattedStartTime");

    // (Optional) Save to SharedPreferences for later use
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('screen_${screenName}_start_time', now.toIso8601String());
  }

  void endScreen(String screenName) {
    final startTime = _screenStartTimes[screenName];
    if (startTime == null) return;

    final duration = DateTime.now().difference(startTime).inSeconds;
    _screenDurations[screenName] = (_screenDurations[screenName] ?? 0) + duration;

    print("🟢 [$screenName] stayed for $duration seconds (total: ${_screenDurations[screenName]}s)");
    _screenStartTimes.remove(screenName);
  }

  int getScreenDuration(String screenName) {
    return _screenDurations[screenName] ?? 0;
  }

  Future<String> getFormattedUsageTime() async {
    final prefs = await SharedPreferences.getInstance();
    final seconds = prefs.getInt('daily_total_duration') ?? 0;

    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    final secs = seconds % 60;

    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  /// ✅ Logging screen duration
  Future<void> logScreenDuration(String screenName, Duration duration) async {
    print("📝 Screen [$screenName] viewed for ${duration.inSeconds} seconds");
  }

  /// ✅ (Optional) Retrieve saved screen start time (formatted)
  Future<String?> getScreenStartTimeFormatted(String screenName) async {
    final prefs = await SharedPreferences.getInstance();
    final isoString = prefs.getString('screen_${screenName}_start_time');
    if (isoString == null) return null;

    final dt = DateTime.parse(isoString);
    return DateFormat('h:mm a, d-MMM-yyyy').format(dt);
  }
  bool hasScreenBeenStarted(String screenName) {
    return _screenDurations.containsKey(screenName) || _screenStartTimes.containsKey(screenName);
  }

  void pauseScreen(String screenName) {
    final startTime = _screenStartTimes[screenName];
    if (startTime == null) return;

    final duration = DateTime.now().difference(startTime).inSeconds;
    _screenDurations[screenName] = (_screenDurations[screenName] ?? 0) + duration;

    print("⏸ [$screenName] paused at ${DateTime.now()} (duration so far: ${_screenDurations[screenName]}s)");
    _screenStartTimes.remove(screenName);
  }

  void resumeScreen(String screenName) {
    final now = DateTime.now();
    _screenStartTimes[screenName] = now;
    print("▶ [$screenName] resumed at $now");
  }

}
