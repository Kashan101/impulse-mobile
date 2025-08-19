import '../../service/session_tracking_service.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'settings_privacy_and_terms_model.dart';
export 'settings_privacy_and_terms_model.dart';

/// create an welcome page for the onboarding, a modern look, clean, with 2
/// texts and one cta button
class SettingsPrivacyAndTermsWidget extends StatefulWidget {
  const SettingsPrivacyAndTermsWidget({super.key});

  static String routeName = 'SettingsPrivacyAndTerms';
  static String routePath = '/settingsPrivacyAndTerms';

  @override
  State<SettingsPrivacyAndTermsWidget> createState() => _SettingsPrivacyAndTermsWidgetState();
}

class _SettingsPrivacyAndTermsWidgetState extends State<SettingsPrivacyAndTermsWidget> {
  late SettingsPrivacyAndTermsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  late DateTime _startTime;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SettingsPrivacyAndTermsModel());
    SessionTrackingService().startScreen("SettingsPrivacyAndTerms");
    _startTime = DateTime.now();
    logReadableStartTime();
  }

  void logReadableStartTime() async {
    final startTimeFormatted = await SessionTrackingService().getScreenStartTimeFormatted("SettingsPrivacyAndTerms");
    if (startTimeFormatted != null) {
      print("📅 SettingsPrivacyAndTerms started at: $startTimeFormatted");
    }
  }
  @override
  void dispose() {
    _model.dispose();
    SessionTrackingService().endScreen("SettingsPrivacyAndTerms");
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
                        print("⏱ Time spent on SettingsPrivacyAndTerms: ${timeSpent.inSeconds} seconds");
                        await SessionTrackingService().logScreenDuration("SettingsPrivacyAndTerms", timeSpent);
                        SessionTrackingService().endScreen("SettingsPrivacyAndTerms");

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
              ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.asset(
                  'assets/images/615ED6BE-39DC-454E-A7C2-BC37E82CD359.png',
                  width: 120.0,
                  height: 120.0,
                  fit: BoxFit.fitHeight,
                ),
              ),
              Text(
                'Impulse Mind\nPrivacy & Terms',
                textAlign: TextAlign.center,
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      font: GoogleFonts.inter(
                        fontWeight: FontWeight.w600,
                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                      color: FlutterFlowTheme.of(context).secondaryText,
                      fontSize: 16.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w600,
                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(5.0, 20.0, 5.0, 0.0),
                child: Text(
                  'Privacy Policy\n\n\n\n\n\nLast updated: [15.07.2025]\n\n\n\n\n\n1. Overview\n\n\n\n\n\nImpulse Mind (“we”, “us”, or “our”) is committed to respecting your privacy. We do not collect personally identifiable information. The app is designed to help you reduce compulsive app usage without compromising your data.\n\n\n\n\n\n2. What We Collect\n\n\n\n\n\nWe do not require an account or personal data to use the app. However, we use:\n\n\n\nGoogle Analytics – to collect anonymized usage data (like session count, time in app, features used).\nFirebase – to ensure performance, monitor errors, and store non-personal app state data.\nRevenueCat – to handle purchases and subscriptions securely through the App Store or Play Store.\n\n\n\n\nAll data is collected anonymously and is not linked to your identity.\n\n\n\n\n\n3. Contacting Support\n\n\n\n\n\nIf you contact us via the support form, we receive your email address only to respond to your inquiry. We do not store or reuse it beyond that communication.\n\n\n\n\n\n4. Data Sharing\n\n\n\n\n\nWe do not sell, rent, or share your data with third parties. Data processed by third-party tools (Google, Firebase, RevenueCat) is subject to their privacy policies.\n\n\n\n\n\n5. International Availability\n\n\n\n\n\nAlthough we operate from Germany, the app is available globally. Your use of the app implies consent to this Privacy Policy, regardless of your location.\n\n\n\n\n\n6. Children’s Privacy\n\n\n\n\n\nThis app is not designed for children under 13. We do not knowingly collect information from children.\n\n\n\n\n\n7. Changes\n\n\n\n\n\nWe may update this Privacy Policy periodically. Your continued use of the app implies acceptance of any changes.\n\n\n\n\n\n8. Contact\n\n\n\n\n\n📩 [support@impulsemind.app]\n\n\n\n\n\n\n\n\n📄 \n\nTerms of Use\n\n\n\n\n\nLast updated: [15.07.2025]\n\n\n\n\n\n1. Agreement\n\n\n\n\n\nBy using Impulse Mind, you agree to these Terms of Use. If you disagree, please stop using the app.\n\n\n\n\n\n2. Use of the App\n\n\n\n\n\nYou may use the app for personal, non-commercial purposes to reduce app usage and regain focus. You may not reverse engineer, copy, or misuse the app or any of its features.\n\n\n\n\n\n3. Intellectual Property\n\n\n\n\n\nAll graphics, features, and content within the app are the property of Impulse Mind. Reproduction or redistribution without permission is prohibited.\n\n\n\n\n\n4. Purchases\n\n\n\n\n\nAll in-app purchases and subscriptions are handled securely via RevenueCat and your respective app store. We do not store your payment information.\n\n\n\n\n\n5. Disclaimer\n\n\n\n\n\nThis app is provided “as is.” While we aim to provide a smooth experience, we do not guarantee error-free operation or guaranteed results from using the app.\n\n\n\n\n\n6. Limitation of Liability\n\n\n\n\n\nWe are not liable for any direct or indirect damage resulting from the use of the app, including lost productivity or time.\n\n\n\n\n\n7. Termination\n\n\n\n\n\nWe reserve the right to revoke access or discontinue service if the app is misused or abused.\n\n\n\n\n\n8. Jurisdiction\n\n\n\n\n\nThese terms are governed by the laws of the Federal Republic of Germany.\n\n\n\n\n\n9. Contact\n\n\n\n\n\n📩 [support@impulsemind.app]',
                  textAlign: TextAlign.center,
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.inter(
                          fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).secondaryText,
                        fontSize: 14.0,
                        letterSpacing: 0.0,
                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
