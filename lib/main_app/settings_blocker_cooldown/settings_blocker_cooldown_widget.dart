import '../../service/session_tracking_service.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'settings_blocker_cooldown_model.dart';
export 'settings_blocker_cooldown_model.dart';

/// create an welcome page for the onboarding, a modern look, clean, with 2
/// texts and one cta button
class SettingsBlockerCooldownWidget extends StatefulWidget {
  const SettingsBlockerCooldownWidget({super.key});

  static String routeName = 'SettingsBlockerCooldown';
  static String routePath = '/settingsBlockerCooldown';

  @override
  State<SettingsBlockerCooldownWidget> createState() => _SettingsBlockerCooldownWidgetState();
}

class _SettingsBlockerCooldownWidgetState extends State<SettingsBlockerCooldownWidget> {
  late SettingsBlockerCooldownModel _model;
  late DateTime _startTime;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SettingsBlockerCooldownModel());
    SessionTrackingService().startScreen("SettingsBlockerCooldown");
    _startTime = DateTime.now();
    logReadableStartTime();
    _model.sliderValue = FFAppState().blockerCooldownDuration; // ✅ Set from state

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  void logReadableStartTime() async {
    final startTimeFormatted =
        await SessionTrackingService().getScreenStartTimeFormatted("SettingsBlockerCooldown");
    if (startTimeFormatted != null) {
      print("📅 SettingsBlockerCooldown started at: $startTimeFormatted");
    }
  }

  @override
  void dispose() {
    _model.dispose();
    SessionTrackingService().endScreen("SettingsBlockerCooldown");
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
                      SessionTrackingService().resumeScreen("SettingsPage");
                      final endTime = DateTime.now();
                      final timeSpent = endTime.difference(_startTime);
                      print("⏱ Time spent on SettingsBlockerCooldown: ${timeSpent.inSeconds} seconds");
                      await SessionTrackingService().logScreenDuration("SettingsBlockerCooldown", timeSpent);
                      SessionTrackingService().endScreen("SettingsBlockerCooldown");

                      context.pop();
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
                  'Blocker Cooldown Duration',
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
                  'This controls how long the blocker screen stays active after you\'ve been stopped from opening a distracting app.\n\nA longer cooldown gives you more time to break the urge and refocus, while a shorter one keeps things flexible. Choose a duration that strikes the right balance between giving yourself a pause and keeping the experience smooth. \n\nYou can adjust this anytime to match your goals and mindset.',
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
                  "${_model.sliderValue?.toStringAsFixed(0)} sec",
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
                  onChanged: (newValue) async {
                    newValue = double.parse(newValue.toStringAsFixed(0));
                    safeSetState(() => _model.sliderValue = newValue);
                    FFAppState().blockerCooldownDuration = newValue;
                    FFAppState().update(() {});
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Cooldown updated to ${newValue.toInt()} minutes")),
                    );
                    print("Cooldown updated to ${newValue.toInt()} minutes");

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
