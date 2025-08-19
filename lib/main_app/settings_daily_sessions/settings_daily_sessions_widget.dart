import '../../service/session_tracking_service.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'settings_daily_sessions_model.dart';
export 'settings_daily_sessions_model.dart';
class SettingsDailySessionsWidget extends StatefulWidget {
  const SettingsDailySessionsWidget({super.key});

  static String routeName = 'SettingsDailySessions';
  static String routePath = '/settingsDailySessions';

  @override
  State<SettingsDailySessionsWidget> createState() => _SettingsDailySessionsWidgetState();
}

class _SettingsDailySessionsWidgetState extends State<SettingsDailySessionsWidget> {
  late SettingsDailySessionsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  late DateTime _startTime;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SettingsDailySessionsModel());
    SessionTrackingService().startScreen("SettingsDailySessions");
    _model.sliderValue = FFAppState().dailySessionsLimits;
    _startTime = DateTime.now();
    logReadableStartTime();
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  void logReadableStartTime() async {
    final startTimeFormatted =
        await SessionTrackingService().getScreenStartTimeFormatted("SettingsDailySessions");
    if (startTimeFormatted != null) {
      print("📅 SettingsDailySessions started at: $startTimeFormatted");
    }
  }

  @override
  void dispose() {
    _model.dispose();
    SessionTrackingService().endScreen("SettingsDailySessions");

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
          child: ListView(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            scrollDirection: Axis.vertical,
            children: [
              Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 0.0, 0.0),
                    child: InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        final endTime = DateTime.now();
                        final timeSpent = endTime.difference(_startTime);
                        print("⏱ Time spent on SettingsTutorial: ${timeSpent.inSeconds} seconds");
                        await SessionTrackingService().logScreenDuration("SettingsDailySessions", timeSpent);
                        SessionTrackingService().endScreen("SettingsDailySessions");
                        SessionTrackingService().resumeScreen("SettingsPage");
                        context.pop();
                      },
                      child: Icon(
                        Icons.arrow_back,
                        color: FlutterFlowTheme.of(context).primary,
                        size: 30.0,
                      ),
                    ),
                  ),
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      context.safePop();
                    },
                    child: GradientText(
                      'Settings',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                            ),
                            fontSize: 32.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                          ),
                      colors: [FlutterFlowTheme.of(context).primary, FlutterFlowTheme.of(context).secondary],
                      gradientDirection: GradientDirection.ltr,
                      gradientType: GradientType.linear,
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(10.0, 40.0, 0.0, 0.0),
                child: Text(
                  'Daily Sessions Limit',
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.inter(
                          fontWeight: FontWeight.w600,
                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).secondaryText,
                        fontSize: 20.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w600,
                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(10.0, 30.0, 10.0, 0.0),
                child: Text(
                  'To help you build healthier habits and reduce impulsive app usage, you can set a daily limit on how often you\'re allowed to open blocked apps.\n\nBy limiting your sessions, you add a layer of intentionality to your choices - making it more likely you\'ll pause before diving into a distracting app.\n\nRemember: The goal isn\'t pertfection, but progress. Set a limit that challenges you - and adjust as needed over time.',
                  textAlign: TextAlign.center,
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
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 90.0, 0.0, 0.0),
                child: Text(
                  _model.sliderValue.toString(),
                  textAlign: TextAlign.center,
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.inter(
                          fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).secondary,
                        fontSize: 40.0,
                        letterSpacing: 0.0,
                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 30.0, 0.0, 0.0),
                child: Slider(
                    activeColor: FlutterFlowTheme.of(context).primary,
                    inactiveColor: FlutterFlowTheme.of(context).alternate,
                    min: 0.0,
                    max: 10.0,
                    value: _model.sliderValue ??= 5.0,
                    divisions: 10,
                    onChanged: (newValue)  {
                      newValue = double.parse(newValue.toStringAsFixed(0));
                      safeSetState(() => _model.sliderValue = newValue);

                      FFAppState().update(() {
                        FFAppState().dailySessionsLimits = _model.sliderValue!;
                      });

                      FFAppState().persist();

                      print("✅ User set daily session limit to: ${_model.sliderValue}");
                      print("📦 Saved limit in app state: ${FFAppState().dailySessionsLimits}");

                    }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
