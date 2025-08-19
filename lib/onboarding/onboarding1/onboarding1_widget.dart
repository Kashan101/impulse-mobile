import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

import '../../service/session_tracking_service.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'onboarding1_model.dart';

export 'onboarding1_model.dart';

class Onboarding1Widget extends StatefulWidget {
  const Onboarding1Widget({super.key});

  static String routeName = 'Onboarding1';
  static String routePath = '/onboarding1';

  @override
  State<Onboarding1Widget> createState() => _Onboarding1WidgetState();
}

class _Onboarding1WidgetState extends State<Onboarding1Widget> {
  late Onboarding1Model _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  late DateTime _startTime;

  @override
  void initState() {
    super.initState();
    print("one time");
    _model = createModel(context, () => Onboarding1Model());
    SessionTrackingService().startScreen("Onboarding1");
    _startTime = DateTime.now();
    loadSessionInfo();
    logReadableStartTime();
  }

  void loadSessionInfo() async {
    final formattedTime = await SessionTrackingService().getFormattedUsageTime();
    final stats = await SessionTrackingService().getTodayStats();
    print("🕒 Formatted time: $formattedTime");
    print("📊 Session count: ${stats['count']}, Total seconds: ${stats['duration']}");
  }

  void logReadableStartTime() async {
    final startTimeFormatted = await SessionTrackingService().getScreenStartTimeFormatted("Onboarding1");
    if (startTimeFormatted != null) {
      print("📅 Onboarding1 started at: $startTimeFormatted");
    }
  }

  @override
  void dispose() {
    _model.dispose();
    SessionTrackingService().endScreen("Onboarding1");
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SafeArea(
          top: true,
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Align(
                                alignment: const AlignmentDirectional(0.0, -1.0),
                                child: Padding(
                                  padding: const EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                                  child: GradientText(
                                    'Reclaim your Focus',
                                    textAlign: TextAlign.center,
                                    style: FlutterFlowTheme.of(context).displayMedium.override(
                                          font: GoogleFonts.interTight(
                                            fontWeight: FontWeight.bold,
                                            fontStyle: FlutterFlowTheme.of(context).displayMedium.fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context).primaryText,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.bold,
                                          fontStyle: FlutterFlowTheme.of(context).displayMedium.fontStyle,
                                        ),
                                    colors: [
                                      FlutterFlowTheme.of(context).primary,
                                      FlutterFlowTheme.of(context).secondary
                                    ],
                                    gradientDirection: GradientDirection.ltr,
                                    gradientType: GradientType.linear,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                                child: AnimatedDefaultTextStyle(
                                  style: FlutterFlowTheme.of(context).bodyLarge.override(
                                        font: GoogleFonts.inter(
                                          fontWeight: FlutterFlowTheme.of(context).bodyLarge.fontWeight,
                                          fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context).secondaryText,
                                        fontSize: 20.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context).bodyLarge.fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                        lineHeight: 1.5,
                                      ),
                                  duration: const Duration(milliseconds: 350),
                                  curve: Curves.easeIn,
                                  child: const Text(
                                    'Impulse helps you break the cycle of compulsive scrolling. \nIt starts now.',
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                            ].divide(const SizedBox(height: 16.0)),
                          ),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8.0),
                            child: Image.asset(
                              'assets/images/615ED6BE-39DC-454E-A7C2-BC37E82CD359.png',
                              width: 200.0,
                              height: 200.0,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ].divide(const SizedBox(height: 32.0)).addToStart(const SizedBox(height: 90.0)),
                      ),
                    ),
                    FFButtonWidget(
                      onPressed: () async {
                        final now = DateTime.now();
                        final today = now.toIso8601String().substring(0, 10);
                        if (FFAppState().lastSessionDate != today) {
                          FFAppState().update(() {
                            FFAppState().dailySessionCount = 0;
                            FFAppState().lastSessionDate = today;
                          });
                          print("🔁 Session count reset for new day: $today");
                        }
                        if (FFAppState().dailySessionCount >= FFAppState().dailySessionsLimits.toInt()) {
                          print("⛔️ Daily session limit reached! (${FFAppState().dailySessionCount}/${FFAppState().dailySessionsLimits})");
                          // ScaffoldMessenger.of(context).showSnackBar(
                          //   const SnackBar(
                          //     content: Text(
                          //       'You have reached your daily session limit.',
                          //       style: TextStyle(color: Colors.white),
                          //     ),
                          //     backgroundColor: Colors.redAccent,
                          //     behavior: SnackBarBehavior.floating,
                          //
                          //     duration: Duration(seconds: 3),
                          //   ),
                          // );
                          context.pushNamed(Onboarding2Widget.routeName);

                          // Optionally still navigate to block screen if needed
                          // context.pushNamed('BlockScreen');
                          return;
                        }
                        FFAppState().update(() {
                          FFAppState().dailySessionCount += 1;
                        });
                        print("✅ Session allowed. New count: ${FFAppState().dailySessionCount}");
                        final endTime = DateTime.now();
                        final timeSpent = endTime.difference(_startTime);
                        print("⏱ Time spent on Onboarding1: ${timeSpent.inSeconds} seconds");
                        await SessionTrackingService().logScreenDuration("Onboarding1", timeSpent);
                        SessionTrackingService().endScreen("Onboarding1");
                        context.pushNamed(Onboarding2Widget.routeName);
                      },
                      text: 'GET STARTED',
                      options: FFButtonOptions(
                        width: double.infinity,
                        height: 56.0,
                        padding: const EdgeInsets.all(8.0),
                        iconPadding: const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: FlutterFlowTheme.of(context).primary,
                        textStyle: FlutterFlowTheme.of(context).titleMedium.override(
                          font: GoogleFonts.interTight(
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context).titleMedium.fontStyle,
                          ),
                          color: Colors.white,
                          fontSize: 20.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w600,
                          fontStyle: FlutterFlowTheme.of(context).titleMedium.fontStyle,
                          shadows: [
                            const Shadow(
                              color: Color(0xFF393E42),
                              offset: Offset(0.0, 3.0),
                              blurRadius: 6.0,
                            )
                          ],
                        ),
                        elevation: 0.0,
                        borderSide: const BorderSide(
                          color: Colors.transparent,
                          width: 1.0,
                        ),
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
