import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

import '../../service/session_tracking_service.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import '../../components/custom_text_widget/custom_title_widget.dart';
import 'onboarding3_model.dart';

export 'onboarding3_model.dart';

/// create an welcome page for the onboarding, a modern look, clean, with 2
/// texts and one cta button
class Onboarding3Widget extends StatefulWidget {
  const Onboarding3Widget({super.key});

  static String routeName = 'Onboarding3';
  static String routePath = '/onboarding3';

  @override
  State<Onboarding3Widget> createState() => _Onboarding3WidgetState();
}

class _Onboarding3WidgetState extends State<Onboarding3Widget> {
  late Onboarding3Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  late DateTime _startTime;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Onboarding3Model());
    SessionTrackingService().startScreen("Onboarding3");
    _startTime = DateTime.now();
    loadSessionInfo();
    logReadableStartTime();

  }

  @override
  void dispose() {
    _model.dispose();
    SessionTrackingService().endScreen("Onboarding3");
    super.dispose();
  }
  void loadSessionInfo() async {
    final formattedTime = await SessionTrackingService().getFormattedUsageTime();
    final stats = await SessionTrackingService().getTodayStats();
    print("🕒 time start on Onboarding3 : $formattedTime");
    print("📊 Session count: ${stats['count']}, Total seconds: ${stats['duration']}");
  }

  void logReadableStartTime() async {
    final startTimeFormatted = await SessionTrackingService().getScreenStartTimeFormatted("Onboarding3");
    if (startTimeFormatted != null) {
      print("📅 Onboarding3 started at: $startTimeFormatted");
    }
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
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Align(
                                  alignment: const AlignmentDirectional(0.0, -1.0),
                                  child: GradientText(
                                    'Why are you here?',
                                    textAlign: TextAlign.center,
                                    style: FlutterFlowTheme.of(context).displayMedium.override(
                                          font: GoogleFonts.interTight(
                                            fontWeight: FontWeight.bold,
                                            fontStyle: FlutterFlowTheme.of(context).displayMedium.fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context).primaryText,
                                          fontSize: 40.0,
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
                              ].divide(const SizedBox(height: 16.0)),
                            ),
                            CustomTitleWidget(
                              text: '🎯Stay focused on my goals',
                              onPressed: () {
                                FFAppState().addToSelectedReasons('🎯Stay focused on my goals');
                                safeSetState(() {});
                              },
                            ),
                            CustomTitleWidget(
                              text: '🏡Be more present in real life',
                              onPressed: () {
                                FFAppState().addToSelectedReasons('🏡Be more present in real life');
                                safeSetState(() {});
                              },
                            ),
                            CustomTitleWidget(
                              text: '🧠Reduce anxiety or stress',
                              onPressed: () {
                                FFAppState().addToSelectedReasons('🧠Reduce anxiety or stress');
                                safeSetState(() {});
                              },
                            ),
                            CustomTitleWidget(
                              text: '📚Get more done at school/work',
                              onPressed: () {
                                FFAppState().addToSelectedReasons('📚Get more done at school/work');
                                safeSetState(() {});
                              },
                            ),
                            CustomTitleWidget(
                              text: '🏝️More free time',
                              onPressed: () {
                                FFAppState().addToSelectedReasons('🏝️More free time');
                                safeSetState(() {});
                              },
                            ),
                            CustomTitleWidget(
                              text: '📵Breaking the habit of endless scrolling ',
                              onPressed: () {
                                FFAppState().addToSelectedReasons('📵Breaking the habit of endless scrolling');
                                safeSetState(() {});
                              },
                            ),
                            CustomTitleWidget(
                              text: 'Other...',
                              onPressed: () {
                                FFAppState().addToSelectedReasons('Other...');
                                safeSetState(() {});
                              },
                            ),
                          ].divide(const SizedBox(height: 32.0)),
                        ),
                      ),
                    ),
                    FFButtonWidget(
                      onPressed: () async {
                        final endTime = DateTime.now();
                        final timeSpent = endTime.difference(_startTime);
                        print("⏱ Time spent on Onboarding3: ${timeSpent.inSeconds} seconds");
                        await SessionTrackingService().logScreenDuration("Onboarding3", timeSpent);
                        SessionTrackingService().endScreen("Onboarding3");
                        context.pushNamed(Onboarding4Widget.routeName);
                      },
                      text: 'CONTINUE',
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
