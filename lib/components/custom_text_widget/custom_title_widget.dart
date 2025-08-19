// reason_button.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../flutter_flow/flutter_flow_theme.dart';
import '../../flutter_flow/flutter_flow_widgets.dart'; // adjust import path

class CustomTitleWidget extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const CustomTitleWidget({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: FFButtonWidget(
            onPressed: onPressed,
            text: text,
            options: FFButtonOptions(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 15),
              iconPadding: EdgeInsets.zero,
              color: FlutterFlowTheme.of(context).secondaryBackground,
              textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                    font: GoogleFonts.interTight(
                      fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                      fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                    ),
                    color: FlutterFlowTheme.of(context).primaryText,
                    letterSpacing: 0.0,
                  ),
              elevation: 0.0,
              borderRadius: BorderRadius.circular(15.0),
              hoverColor: FlutterFlowTheme.of(context).secondaryBackground,
            ),
          ),
        ),
      ],
    );
  }
}
