import '/flutter_lib/flutter_lib_theme.dart';
import '/flutter_lib/flutter_lib_util.dart';
import '/flutter_lib/flutter_lib_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'confirmation_model.dart';
export 'confirmation_model.dart';

/// Create a simple confirmation screen.
///
/// Centered layout with large icon (green check or red warning).
/// Below icon, bold text “Submission Approved” or “Feedback Sent”.
/// Add small description line and a single neutral button “Back”.
/// Use white background and minimal style.
class ConfirmationWidget extends StatefulWidget {
  const ConfirmationWidget({super.key});

  static String routeName = 'Confirmation';
  static String routePath = '/confirmation';

  @override
  State<ConfirmationWidget> createState() => _ConfirmationWidgetState();
}

class _ConfirmationWidgetState extends State<ConfirmationWidget> {
  late ConfirmationModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ConfirmationModel());
  }

  @override
  void dispose() {
    _model.dispose();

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
        backgroundColor: Colors.white,
        body: SafeArea(
          top: true,
          child: Align(
            alignment: AlignmentDirectional(0.0, 0.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  Icons.check_circle_rounded,
                  color: Colors.green,
                  size: 80.0,
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(
                    32.0,
                    24.0,
                    32.0,
                    0.0,
                  ),
                  child: Text(
                    'Submission Approved',
                    style: FlutterLibTheme.of(context).headlineMedium.override(
                      font: GoogleFonts.interTight(
                        fontWeight: FontWeight.bold,
                        fontStyle: FlutterLibTheme.of(
                          context,
                        ).headlineMedium.fontStyle,
                      ),
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.bold,
                      fontStyle: FlutterLibTheme.of(
                        context,
                      ).headlineMedium.fontStyle,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(
                    32.0,
                    12.0,
                    32.0,
                    32.0,
                  ),
                  child: Text(
                    'Your request has been successfully processed and is now under review.',
                    textAlign: TextAlign.center,
                    style: FlutterLibTheme.of(context).bodyMedium.override(
                      font: GoogleFonts.inter(
                        fontWeight: FlutterLibTheme.of(
                          context,
                        ).bodyMedium.fontWeight,
                        fontStyle: FlutterLibTheme.of(
                          context,
                        ).bodyMedium.fontStyle,
                      ),
                      color: FlutterLibTheme.of(context).secondaryText,
                      letterSpacing: 0.0,
                      fontWeight: FlutterLibTheme.of(
                        context,
                      ).bodyMedium.fontWeight,
                      fontStyle: FlutterLibTheme.of(
                        context,
                      ).bodyMedium.fontStyle,
                    ),
                  ),
                ),
                FFButtonWidget(
                  onPressed: () async {
                    context.safePop();
                  },
                  text: 'Back',
                  options: FFButtonOptions(
                    height: 48.0,
                    padding: EdgeInsetsDirectional.fromSTEB(
                      32.0,
                      0.0,
                      32.0,
                      0.0,
                    ),
                    iconPadding: EdgeInsetsDirectional.fromSTEB(
                      0.0,
                      0.0,
                      0.0,
                      0.0,
                    ),
                    color: FlutterLibTheme.of(context).secondaryBackground,
                    textStyle: FlutterLibTheme.of(context).titleSmall.override(
                      font: GoogleFonts.interTight(
                        fontWeight: FlutterLibTheme.of(
                          context,
                        ).titleSmall.fontWeight,
                        fontStyle: FlutterLibTheme.of(
                          context,
                        ).titleSmall.fontStyle,
                      ),
                      color: FlutterLibTheme.of(context).primaryText,
                      letterSpacing: 0.0,
                      fontWeight: FlutterLibTheme.of(
                        context,
                      ).titleSmall.fontWeight,
                      fontStyle: FlutterLibTheme.of(
                        context,
                      ).titleSmall.fontStyle,
                    ),
                    elevation: 0.0,
                    borderSide: BorderSide(
                      color: FlutterLibTheme.of(context).alternate,
                      width: 1.0,
                    ),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
