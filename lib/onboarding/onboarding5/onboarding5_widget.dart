import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

import '../../service/session_tracking_service.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'onboarding5_model.dart';

export 'onboarding5_model.dart';

/// create an welcome page for the onboarding, a modern look, clean, with 2
/// texts and one cta button
class Onboarding5Widget extends StatefulWidget {
  const Onboarding5Widget({super.key});

  static String routeName = 'Onboarding5';
  static String routePath = '/onboarding5';

  @override
  State<Onboarding5Widget> createState() => _Onboarding5WidgetState();
}

class _Onboarding5WidgetState extends State<Onboarding5Widget> {
  late Onboarding5Model _model;
  late DateTime _startTime;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Onboarding5Model());
    SessionTrackingService().startScreen("Onboarding5");
    _startTime = DateTime.now();
    loadSessionInfo();
    logReadableStartTime();
  }

  @override
  void dispose() {
    _model.dispose();
    SessionTrackingService().endScreen("Onboarding5");
    super.dispose();
  }

  void loadSessionInfo() async {
    final formattedTime = await SessionTrackingService().getFormattedUsageTime();
    final stats = await SessionTrackingService().getTodayStats();
    print("🕒 time start on Onboarding5 : $formattedTime");
    print("📊 Session count: ${stats['count']}, Total seconds: ${stats['duration']}");
  }

  void logReadableStartTime() async {
    final startTimeFormatted = await SessionTrackingService().getScreenStartTimeFormatted("Onboarding5");
    if (startTimeFormatted != null) {
      print("📅 Onboarding5 started at: $startTimeFormatted");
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
                padding: EdgeInsets.all(24.0),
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
                                  alignment: AlignmentDirectional(0.0, -1.0),
                                  child: GradientText(
                                    'Why It\'s worth it',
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
                                AnimatedDefaultTextStyle(
                                  style: FlutterFlowTheme.of(context).bodyLarge.override(
                                        font: GoogleFonts.inter(
                                          fontWeight: FlutterFlowTheme.of(context).bodyLarge.fontWeight,
                                          fontStyle: FontStyle.italic,
                                        ),
                                        color: FlutterFlowTheme.of(context).secondaryText,
                                        fontSize: 14.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context).bodyLarge.fontWeight,
                                        fontStyle: FontStyle.italic,
                                        lineHeight: 1.5,
                                      ),
                                  duration: Duration(milliseconds: 350),
                                  curve: Curves.easeIn,
                                  child: Text(
                                    '🧠   Improved Focus\nLimiting social media helps increase attention span and productivity.\nHarvard Business Review',
                                    textAlign: TextAlign.start,
                                  ),
                                ),
                              ].divide(SizedBox(height: 16.0)),
                            ),
                            Text(
                              '⚡️  More Energy & Motivation\nLess Social Media frees mental space, helping you feel more energized and driven.\nJournal of Behavioral Addictions, 2017',
                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                      fontStyle: FontStyle.italic,
                                    ),
                                    color: FlutterFlowTheme.of(context).secondaryText,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                    fontStyle: FontStyle.italic,
                                  ),
                            ),
                            Text(
                              '📈Reducing social media use is linked to smarter spending and better financial habits\nJournal of Consumer Research,2020',
                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context).secondaryText,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                  ),
                            ),
                            Text(
                              '🕊️  Better Mental Health\nReducing Social Media can lower anxiety and depression symptoms.\nJournal of Social and Clinical Psychology, 2018',
                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context).secondaryText,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                  ),
                            ),
                            Text(
                              '🙌  Higher Self-Esteem\nLess social Media use is linked to better body image and confidence.\nAmerican Psychological Association (APA)',
                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context).secondaryText,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                  ),
                            ),
                          ].divide(SizedBox(height: 32.0)),
                        ),
                      ),
                    ),
                    FFButtonWidget(
                      onPressed: () async {
                        final endTime = DateTime.now();
                        final timeSpent = endTime.difference(_startTime);
                        print("⏱ Time spent on Onboarding5: ${timeSpent.inSeconds} seconds");
                        await SessionTrackingService().logScreenDuration("Onboarding5", timeSpent);
                        SessionTrackingService().endScreen("Onboarding5");
                        context.pushNamed(Onboarding6Widget.routeName);
                      },
                      text: 'CONTINUE',
                      options: FFButtonOptions(
                        width: double.infinity,
                        height: 56.0,
                        padding: EdgeInsets.all(8.0),
                        iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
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
                            Shadow(
                              color: Color(0xFF393E42),
                              offset: Offset(0.0, 3.0),
                              blurRadius: 6.0,
                            )
                          ],
                        ),
                        elevation: 0.0,
                        borderSide: BorderSide(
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
