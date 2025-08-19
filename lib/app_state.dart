import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'model/daily_session_log_model/daily_session_log_model.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  late SharedPreferences prefs;

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();

    _safeInit(() {
      _dailySessionsLimits = prefs.getDouble('ff_dailySessionsLimits') ?? 0.0;
    });

    _safeInit(() {
      _selectedReasons =
          prefs.getStringList('ff_selectedReasons') ?? <String>[];
    });

    _safeInit(() {
      _dailyFacts = prefs.getStringList('ff_dailyFacts') ?? <String>[];
    });

    _safeInit(() {
      _dailySessionCount = prefs.getInt('ff_dailySessionCount') ?? 0;
    });

    _safeInit(() {
      _lastSessionDate = prefs.getString('ff_lastSessionDate') ?? '';
    });

    _safeInit(() {
      _blockerCooldownDuration =
          prefs.getDouble('ff_blockerCooldownDuration') ?? 5.0;
    });
    _safeInit(() {
      _blockerSessionLength = prefs.getDouble('ff_blockerSessionLength') ?? 10.0;
    });
    _safeInit(() {
      _weeklySessionHistory = prefs.getStringList('ff_weeklySessionHistory') ?? <String>[];
    });
    _safeInit(() {
      _showBlockerScreen = prefs.getBool('ff_showBlockerScreen') ?? true;
    });


  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }
// ✅ Blocker screen toggle
  bool _showBlockerScreen = true;

  bool get showBlockerScreen => _showBlockerScreen;

  set showBlockerScreen(bool value) {
    _showBlockerScreen = value;
    prefs.setBool('ff_showBlockerScreen', value); // Save in SharedPreferences
    notifyListeners(); // Notify UI
  }

  // Daily session limit
  double _dailySessionsLimits = 0.0;
  double get dailySessionsLimits => _dailySessionsLimits;
  set dailySessionsLimits(double value) {
    _dailySessionsLimits = value;
    prefs.setDouble('ff_dailySessionsLimits', value);
  }

  // ✅ Cooldown Duration
  double _blockerCooldownDuration = 5.0;
  double get blockerCooldownDuration => _blockerCooldownDuration;
  set blockerCooldownDuration(double value) {
    _blockerCooldownDuration = value;
    prefs.setDouble('ff_blockerCooldownDuration', value);
  }
// ✅ Blocker session length (in minutes)
  double _blockerSessionLength = 10.0; // Default: 10 minutes
  double get blockerSessionLength => _blockerSessionLength;
  set blockerSessionLength(double value) {
    _blockerSessionLength = value;
    prefs.setDouble('ff_blockerSessionLength', value);
  }
  void addTodaySessionLog({
    required int used,
    required int limit,
    required double sessionLength,
  }) {
    final todayDate = DateTime.now();
    final formattedDate =
        "${todayDate.year.toString().padLeft(4, '0')}-${todayDate.month.toString().padLeft(2, '0')}-${todayDate.day.toString().padLeft(2, '0')}";

    final newLog = DailySessionLog(
      date: formattedDate,
      used: used,
      limit: limit,
      sessionLength: sessionLength,
    );

    final updatedHistory = List<String>.from(_weeklySessionHistory);
    updatedHistory.add(jsonEncode(newLog.toJson()));

    FFAppState().weeklySessionHistory = updatedHistory;

    print("✅ Added today's session log: ${newLog.toJson()}");
  }

// New field to store historical session data as JSON strings
  List<String> _weeklySessionHistory = [];
  List<String> get weeklySessionHistory => _weeklySessionHistory;
  set weeklySessionHistory(List<String> value) {
    _weeklySessionHistory = value;
    prefs.setStringList('ff_weeklySessionHistory', value);
  }

  // Selected reasons
  List<String> _selectedReasons = [];
  List<String> get selectedReasons => _selectedReasons;
  set selectedReasons(List<String> value) {
    _selectedReasons = value;
    prefs.setStringList('ff_selectedReasons', value);
  }

  // Daily facts
  List<String> _dailyFacts = [];
  List<String> get dailyFacts => _dailyFacts;
  set dailyFacts(List<String> value) {
    _dailyFacts = value;
    prefs.setStringList('ff_dailyFacts', value);
  }

  // ✅ Session count
  int _dailySessionCount = 0;
  int get dailySessionCount => _dailySessionCount;
  set dailySessionCount(int value) {
    _dailySessionCount = value;
    prefs.setInt('ff_dailySessionCount', value);
  }

  // ✅ Last session date
  String _lastSessionDate = '';
  String get lastSessionDate => _lastSessionDate;
  set lastSessionDate(String value) {
    _lastSessionDate = value;
    prefs.setString('ff_lastSessionDate', value);
  }

  // ------- Helpers for selectedReasons --------
  void addToSelectedReasons(String value) {
    _selectedReasons.add(value);
    prefs.setStringList('ff_selectedReasons', _selectedReasons);
  }

  void removeFromSelectedReasons(String value) {
    _selectedReasons.remove(value);
    prefs.setStringList('ff_selectedReasons', _selectedReasons);
  }

  void removeAtIndexFromSelectedReasons(int index) {
    _selectedReasons.removeAt(index);
    prefs.setStringList('ff_selectedReasons', _selectedReasons);
  }

  void updateSelectedReasonsAtIndex(
      int index,
      String Function(String) updateFn,
      ) {
    _selectedReasons[index] = updateFn(_selectedReasons[index]);
    prefs.setStringList('ff_selectedReasons', _selectedReasons);
  }

  void insertAtIndexInSelectedReasons(int index, String value) {
    _selectedReasons.insert(index, value);
    prefs.setStringList('ff_selectedReasons', _selectedReasons);
  }

  // ------- Helpers for dailyFacts --------
  void addToDailyFacts(String value) {
    _dailyFacts.add(value);
    prefs.setStringList('ff_dailyFacts', _dailyFacts);
  }

  void removeFromDailyFacts(String value) {
    _dailyFacts.remove(value);
    prefs.setStringList('ff_dailyFacts', _dailyFacts);
  }

  void removeAtIndexFromDailyFacts(int index) {
    _dailyFacts.removeAt(index);
    prefs.setStringList('ff_dailyFacts', _dailyFacts);
  }

  void updateDailyFactsAtIndex(
      int index,
      String Function(String) updateFn,
      ) {
    _dailyFacts[index] = updateFn(_dailyFacts[index]);
    prefs.setStringList('ff_dailyFacts', _dailyFacts);
  }

  void insertAtIndexInDailyFacts(int index, String value) {
    _dailyFacts.insert(index, value);
    prefs.setStringList('ff_dailyFacts', _dailyFacts);
  }

  // ✅ Persist all
  void persist() {
    prefs.setDouble('ff_dailySessionsLimits', _dailySessionsLimits);
    prefs.setStringList('ff_selectedReasons', _selectedReasons);
    prefs.setStringList('ff_dailyFacts', _dailyFacts);
    prefs.setInt('ff_dailySessionCount', _dailySessionCount);
    prefs.setString('ff_lastSessionDate', _lastSessionDate);
    prefs.setDouble('ff_blockerCooldownDuration', _blockerCooldownDuration);
  }
}

// ---------- Safe Initialization Helpers ----------
void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
