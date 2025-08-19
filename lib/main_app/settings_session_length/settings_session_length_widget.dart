import '../../service/session_tracking_service.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'settings_session_length_model.dart';
export 'settings_session_length_model.dart';

/// create an welcome page for the onboarding, a modern look, clean, with 2
/// texts and one cta button
class SettingsSessionLengthWidget extends StatefulWidget {
  const SettingsSessionLengthWidget({super.key});

  static String routeName = 'SettingsSessionLength';
  static String routePath = '/settingsSessionLength';

  @override
  State<SettingsSessionLengthWidget> createState() => _SettingsSessionLengthWidgetState();
}

class _SettingsSessionLengthWidgetState extends State<SettingsSessionLengthWidget> {
  late SettingsSessionLengthModel _model;
  late DateTime _startTime;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SettingsSessionLengthModel());
    _model.sliderValue = FFAppState().blockerSessionLength; // 🔥 Load saved value

    SessionTrackingService().startScreen("SettingsSessionLength");
    _startTime = DateTime.now();
    logReadableStartTime();
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }
  void logReadableStartTime() async {
    final startTimeFormatted = await SessionTrackingService().getScreenStartTimeFormatted("SettingsSessionLength");
    if (startTimeFormatted != null) {
      print("📅 SettingsSessionLength started at: $startTimeFormatted");
    }
  }

  @override
  void dispose() {
    _model.dispose();
    SessionTrackingService().endScreen("SettingsSessionLength");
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
                        SessionTrackingService().resumeScreen("SettingsPage");
                        final endTime = DateTime.now();
                        final timeSpent = endTime.difference(_startTime);
                        print("⏱ Time spent on SettingsSessionLength: ${timeSpent.inSeconds} seconds");
                        await SessionTrackingService().logScreenDuration("SettingsSessionLength", timeSpent);
                        SessionTrackingService().endScreen("SettingsSessionLength");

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
                  'Average session length',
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
                  'To estimate how much time you\'ve saved by avoiding distracting apps, we use an average session length. This represents how long you typically spend on a single app session.\n\nBy default, we assume 10 minutes per session. If your sessions are usually longer or shorter, feel free to adjust this number to better reflect your habits. This helps Impulse provide more accurate and meaningful insights.',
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
                  "${_model.sliderValue?.toStringAsFixed(0)} mins",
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
                  max: 60.0,
                  value: _model.sliderValue ??= 10.0,
                  divisions: 60,
                  onChanged: (newValue) async {
                    newValue = double.parse(newValue.toStringAsFixed(0));
                    safeSetState(() => _model.sliderValue = newValue);
                    FFAppState().blockerSessionLength = newValue;
                    FFAppState().update(() {});
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("session length updated to ${newValue.toInt()} minutes")),
                    );
                    print("session length updated to ${newValue.toInt()} minutes");

                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
