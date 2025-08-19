import 'dart:async';

import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'block_screen_model.dart';
export 'block_screen_model.dart';

class BlockScreenWidget extends StatefulWidget {
  const BlockScreenWidget({super.key});

  static String routeName = 'BlockScreen';
  static String routePath = '/blockScreen';

  @override
  State<BlockScreenWidget> createState() => _BlockScreenWidgetState();
}

class _BlockScreenWidgetState extends State<BlockScreenWidget> with TickerProviderStateMixin {
  late BlockScreenModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  final animationsMap = <String, AnimationInfo>{};

  Timer? _timer;
  int _remainingSeconds = 0;

  bool canProceed = false;
  bool proceeded = false;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BlockScreenModel());

    // Read cooldown from app state (assumed in seconds)
    final int cooldownSeconds = FFAppState().blockerCooldownDuration.toInt();
    _startCountdown(cooldownSeconds);

    animationsMap.addAll({
      'imageOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(curve: Curves.easeInOut, delay: 0.ms, duration: 1500.ms, begin: 0.0, end: 1.0),
        ],
      ),
      'textOnPageLoadAnimation1': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(curve: Curves.easeInOut, delay: 0.ms, duration: 1500.ms, begin: 0.0, end: 1.0),
        ],
      ),
      'textOnPageLoadAnimation2': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(curve: Curves.easeInOut, delay: 0.ms, duration: 1500.ms, begin: 0.0, end: 1.0),
        ],
      ),
      'timerOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(curve: Curves.easeInOut, delay: 0.ms, duration: 1500.ms, begin: 0.0, end: 1.0),
        ],
      ),
      'textOnPageLoadAnimation3': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(curve: Curves.easeInOut, delay: 0.ms, duration: 1500.ms, begin: 0.0, end: 1.0),
        ],
      ),
      'buttonOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(curve: Curves.easeInOut, delay: 0.ms, duration: 1500.ms, begin: 0.0, end: 1.0),
        ],
      ),
    });

    // ensure the initial build sees the state
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  void _startCountdown(int seconds) {
    // Cancel any existing timer
    _timer?.cancel();
    _remainingSeconds = seconds.clamp(0, 999999);

    // If zero or less, allow proceed immediately
    if (_remainingSeconds <= 0) {
      setState(() {
        canProceed = true;
      });
      return;
    }

    // ensure button disabled initially
    setState(() {
      canProceed = false;
    });

    // Start periodic timer that ticks every second
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      setState(() {
        _remainingSeconds = _remainingSeconds - 1;
        if (_remainingSeconds <= 0) {
          canProceed = true;
          timer.cancel();
        }
      });
    });
  }

  String _displayTime(int seconds) {
    if (seconds <= 0) return '0';
    if (seconds >= 60) {
      final m = seconds ~/ 60;
      final s = seconds % 60;
      return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
    } else {
      return seconds.toString();
    }
  }

  void _proceed() {
    setState(() {
      proceeded = true;
    });

    FFAppState().dailySessionCount += 1;
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _timer?.cancel();
    if (!proceeded) {
      FFAppState().addTodaySessionLog(
        used: FFAppState().dailySessionCount,
        limit: FFAppState().dailySessionsLimits.toInt(),
        sessionLength: FFAppState().blockerSessionLength,
      );
    }
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<FFAppState>();
    final bool isLimitReached = appState.dailySessionCount >= appState.dailySessionsLimits;
    final int remainingSessions = (appState.dailySessionsLimits - appState.dailySessionCount).toInt();

    // NOTE: If you want the timer to restart when appState.blockerCooldownDuration changes
    // while this page is visible, you can detect changes here and call _startCountdown(newSeconds).
    // For now it uses the value read in initState (common pattern).

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: const Color(0xFF09C9E7),
        body: SafeArea(
          top: true,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(0.0, 100.0, 0.0, 0.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.asset(
                    'assets/images/615ED6BE-39DC-454E-A7C2-BC37E82CD359.png',
                    width: 120.0,
                    height: 120.0,
                    fit: BoxFit.contain,
                  ),
                ).animateOnPageLoad(animationsMap['imageOnPageLoadAnimation']!),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 0.0),
                child: Text(
                  'Take a Pause. \nYou\'ve got this.',
                  textAlign: TextAlign.center,
                  style: FlutterFlowTheme.of(context).bodyMedium.copyWith(
                    fontSize: 30.0,
                    fontWeight: FontWeight.w600,
                    color: FlutterFlowTheme.of(context).info,
                  ),
                ).animateOnPageLoad(animationsMap['textOnPageLoadAnimation1']!),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(15.0, 25.0, 15.0, 0.0),
                child: Text(
                  'You opened the app out of habit. Let\'s take a moment to reset.',
                  textAlign: TextAlign.center,
                  style: FlutterFlowTheme.of(context).bodyMedium.copyWith(
                    fontSize: 18.0,
                    color: FlutterFlowTheme.of(context).alternate,
                  ),
                ).animateOnPageLoad(animationsMap['textOnPageLoadAnimation2']!),
              ),
              // Countdown display
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                child: Text(
                  _displayTime(_remainingSeconds),
                  textAlign: TextAlign.center,
                  style: FlutterFlowTheme.of(context).headlineSmall.copyWith(
                    fontSize: 40.0,
                    color: FlutterFlowTheme.of(context).primary,
                  ),
                ).animateOnPageLoad(animationsMap['timerOnPageLoadAnimation']!),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(0.0, 25.0, 0.0, 0.0),
                child: GradientText(
                  '\nDistraction is easy. Focus is Freedom',
                  textAlign: TextAlign.center,
                  style: FlutterFlowTheme.of(context).bodyMedium.copyWith(fontSize: 18.0),
                  colors: const [Color(0xFF2916D3), Color(0xFF631ACC)],
                  gradientDirection: GradientDirection.ltr,
                  gradientType: GradientType.linear,
                ).animateOnPageLoad(animationsMap['textOnPageLoadAnimation3']!),
              ),
              /// first commit
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(0.0, 180.0, 0.0, 0.0),
                child: Text(
                  '$remainingSessions Sessions left',
                  textAlign: TextAlign.center,
                  style: FlutterFlowTheme.of(context).bodyMedium.copyWith(
                    fontSize: 16.0,
                    color: FlutterFlowTheme.of(context).info,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(10.0, 5.0, 10.0, 0.0),
                child: FFButtonWidget(
                  onPressed: (canProceed && !isLimitReached) ? _proceed : null,
                  text: isLimitReached ? 'Limit Reached' : (canProceed ? 'Proceed Anyway' : 'Please wait...'),
                  options: FFButtonOptions(
                    height: 50.0,
                    padding: const EdgeInsetsDirectional.fromSTEB(16.0, 10.0, 16.0, 0.0),
                    color: FlutterFlowTheme.of(context).primary,
                    textStyle: FlutterFlowTheme.of(context).titleSmall.copyWith(
                      color: Colors.white,
                    ),
                    elevation: 0.0,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ).animateOnPageLoad(animationsMap['buttonOnPageLoadAnimation']!),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
