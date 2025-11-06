import '/flutter_lib/flutter_lib_drop_down.dart';
import '/flutter_lib/flutter_lib_theme.dart';
import '/flutter_lib/flutter_lib_util.dart';
import '/flutter_lib/flutter_lib_widgets.dart';
import '/flutter_lib/form_field_controller.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'submission_review_model.dart';
export 'submission_review_model.dart';

/// "Create an Admin Submission Review Page UI with a clean, modern dashboard
/// look using white, light gray, and subtle green accent colors.
///
/// The page should contain:
///
/// A page title at the top: 'Submission Review'
///
/// A search bar with placeholder 'Search submissions…'
///
/// A filter dropdown with options like: 'All', 'Pending', 'Approved',
/// 'Rejected'
///
/// A data table below showing sample submission entries with the following
/// columns:
///
/// Submission ID
///
/// User Name
///
/// Submission Date
///
/// Status (with colored badges: green for approved, red for rejected, yellow
/// for pending)
///
/// Action buttons: 'View', 'Approve', 'Reject'
///
/// Make the table scrollable and responsive
///
/// Add soft shadows, card backgrounds, rounded corners, and balanced padding.
///
/// Use a minimalist admin design style similar to Notion or Google Workspace.
class SubmissionReviewWidget extends StatefulWidget {
  const SubmissionReviewWidget({super.key});

  static String routeName = 'SubmissionReview';
  static String routePath = '/submissionReview';

  @override
  State<SubmissionReviewWidget> createState() => _SubmissionReviewWidgetState();
}

class _SubmissionReviewWidgetState extends State<SubmissionReviewWidget> {
  late SubmissionReviewModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SubmissionReviewModel());

    _model.textController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();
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
        backgroundColor: Color(0xFFF8F9FA),
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          context.safePop();
                        },
                        child: Icon(
                          Icons.arrow_back,
                          color: FlutterLibTheme.of(context).primaryText,
                          size: 33.0,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                          12.0,
                          0.0,
                          0.0,
                          0.0,
                        ),
                        child: Text(
                          'Submission Review',
                          style: FlutterLibTheme.of(context).headlineLarge
                              .override(
                                font: GoogleFonts.interTight(
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FlutterLibTheme.of(
                                    context,
                                  ).headlineLarge.fontStyle,
                                ),
                                color: Color(0xFF1A1A1A),
                                fontSize: 28.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterLibTheme.of(
                                  context,
                                ).headlineLarge.fontStyle,
                              ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _model.textController,
                          focusNode: _model.textFieldFocusNode,
                          autofocus: false,
                          textInputAction: TextInputAction.search,
                          obscureText: false,
                          decoration: InputDecoration(
                            hintText: 'Search submissions...',
                            hintStyle: FlutterLibTheme.of(context).bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterLibTheme.of(
                                      context,
                                    ).bodyMedium.fontWeight,
                                    fontStyle: FlutterLibTheme.of(
                                      context,
                                    ).bodyMedium.fontStyle,
                                  ),
                                  color: Color(0xFF9CA3AF),
                                  fontSize: 14.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterLibTheme.of(
                                    context,
                                  ).bodyMedium.fontWeight,
                                  fontStyle: FlutterLibTheme.of(
                                    context,
                                  ).bodyMedium.fontStyle,
                                ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0xFFE5E7EB),
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0xFF10B981),
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0x00000000),
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0x00000000),
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: EdgeInsetsDirectional.fromSTEB(
                              16.0,
                              12.0,
                              16.0,
                              12.0,
                            ),
                            prefixIcon: Icon(
                              Icons.search_rounded,
                              color: Color(0xFF9CA3AF),
                              size: 20.0,
                            ),
                          ),
                          style: FlutterLibTheme.of(context).bodyMedium
                              .override(
                                font: GoogleFonts.inter(
                                  fontWeight: FlutterLibTheme.of(
                                    context,
                                  ).bodyMedium.fontWeight,
                                  fontStyle: FlutterLibTheme.of(
                                    context,
                                  ).bodyMedium.fontStyle,
                                ),
                                color: Color(0xFF1A1A1A),
                                fontSize: 14.0,
                                letterSpacing: 0.0,
                                fontWeight: FlutterLibTheme.of(
                                  context,
                                ).bodyMedium.fontWeight,
                                fontStyle: FlutterLibTheme.of(
                                  context,
                                ).bodyMedium.fontStyle,
                              ),
                          cursorColor: Color(0xFF10B981),
                          validator: _model.textControllerValidator.asValidator(
                            context,
                          ),
                        ),
                      ),
                      FlutterLibDropDown<String>(
                        controller: _model.dropDownValueController ??=
                            FormFieldController<String>(
                              _model.dropDownValue ??= 'All',
                            ),
                        options: ['All', 'Pending', 'Approved', 'Rejected'],
                        onChanged: (val) =>
                            safeSetState(() => _model.dropDownValue = val),
                        width: 160.0,
                        height: 44.0,
                        textStyle: FlutterLibTheme.of(context).bodyMedium
                            .override(
                              font: GoogleFonts.inter(
                                fontWeight: FontWeight.w500,
                                fontStyle: FlutterLibTheme.of(
                                  context,
                                ).bodyMedium.fontStyle,
                              ),
                              color: Color(0xFF1A1A1A),
                              fontSize: 14.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterLibTheme.of(
                                context,
                              ).bodyMedium.fontStyle,
                            ),
                        hintText: 'Filter',
                        icon: Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: Color(0xFF9CA3AF),
                          size: 20.0,
                        ),
                        fillColor: Colors.white,
                        elevation: 0.0,
                        borderColor: Color(0xFFE5E7EB),
                        borderWidth: 1.0,
                        borderRadius: 12.0,
                        margin: EdgeInsetsDirectional.fromSTEB(
                          22.0,
                          0.0,
                          0.0,
                          0.0,
                        ),
                        hidesUnderline: true,
                        isSearchable: false,
                        isMultiSelect: false,
                      ),
                    ].divide(SizedBox(width: 16.0)),
                  ),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 8.0,
                          color: Color(0x0D000000),
                          offset: Offset(0.0, 2.0),
                        ),
                      ],
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                              24.0,
                              16.0,
                              24.0,
                              16.0,
                            ),
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Color(0xFFF9FAFB),
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(12.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        'Submission ID',
                                        style: FlutterLibTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight: FontWeight.w600,
                                                fontStyle: FlutterLibTheme.of(
                                                  context,
                                                ).labelMedium.fontStyle,
                                              ),
                                              color: Color(0xFF6B7280),
                                              fontSize: 12.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              fontStyle: FlutterLibTheme.of(
                                                context,
                                              ).labelMedium.fontStyle,
                                            ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        'User Name',
                                        style: FlutterLibTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight: FontWeight.w600,
                                                fontStyle: FlutterLibTheme.of(
                                                  context,
                                                ).labelMedium.fontStyle,
                                              ),
                                              color: Color(0xFF6B7280),
                                              fontSize: 12.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              fontStyle: FlutterLibTheme.of(
                                                context,
                                              ).labelMedium.fontStyle,
                                            ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        'Date',
                                        style: FlutterLibTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight: FontWeight.w600,
                                                fontStyle: FlutterLibTheme.of(
                                                  context,
                                                ).labelMedium.fontStyle,
                                              ),
                                              color: Color(0xFF6B7280),
                                              fontSize: 12.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              fontStyle: FlutterLibTheme.of(
                                                context,
                                              ).labelMedium.fontStyle,
                                            ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        'Status',
                                        style: FlutterLibTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight: FontWeight.w600,
                                                fontStyle: FlutterLibTheme.of(
                                                  context,
                                                ).labelMedium.fontStyle,
                                              ),
                                              color: Color(0xFF6B7280),
                                              fontSize: 12.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              fontStyle: FlutterLibTheme.of(
                                                context,
                                              ).labelMedium.fontStyle,
                                            ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        'Actions',
                                        style: FlutterLibTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight: FontWeight.w600,
                                                fontStyle: FlutterLibTheme.of(
                                                  context,
                                                ).labelMedium.fontStyle,
                                              ),
                                              color: Color(0xFF6B7280),
                                              fontSize: 12.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              fontStyle: FlutterLibTheme.of(
                                                context,
                                              ).labelMedium.fontStyle,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          ListView(
                            padding: EdgeInsets.zero,
                            primary: false,
                            shrinkWrap: true,
                            scrollDirection: Axis.vertical,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                  24.0,
                                  16.0,
                                  24.0,
                                  16.0,
                                ),
                                child: Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Color(0xFFF1F5F9),
                                      width: 0.0,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          '#SUB-001',
                                          style: FlutterLibTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight: FontWeight.w500,
                                                  fontStyle: FlutterLibTheme.of(
                                                    context,
                                                  ).bodyMedium.fontStyle,
                                                ),
                                                color: Color(0xFF1A1A1A),
                                                fontSize: 14.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w500,
                                                fontStyle: FlutterLibTheme.of(
                                                  context,
                                                ).bodyMedium.fontStyle,
                                              ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Text(
                                          'John Smith',
                                          style: FlutterLibTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterLibTheme.of(
                                                        context,
                                                      ).bodyMedium.fontWeight,
                                                  fontStyle: FlutterLibTheme.of(
                                                    context,
                                                  ).bodyMedium.fontStyle,
                                                ),
                                                color: Color(0xFF1A1A1A),
                                                fontSize: 14.0,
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
                                      Expanded(
                                        child: Text(
                                          '2025-01-15',
                                          style: FlutterLibTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterLibTheme.of(
                                                        context,
                                                      ).bodyMedium.fontWeight,
                                                  fontStyle: FlutterLibTheme.of(
                                                    context,
                                                  ).bodyMedium.fontStyle,
                                                ),
                                                color: Color(0xFF6B7280),
                                                fontSize: 14.0,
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
                                      Expanded(
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                0.0,
                                                0.0,
                                                22.0,
                                                0.0,
                                              ),
                                          child: Container(
                                            width: 80.0,
                                            decoration: BoxDecoration(
                                              color: Color(0xFFF0FDF4),
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            child: Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    12.0,
                                                    6.0,
                                                    12.0,
                                                    6.0,
                                                  ),
                                              child: Text(
                                                'Approved',
                                                textAlign: TextAlign.center,
                                                style:
                                                    FlutterLibTheme.of(
                                                      context,
                                                    ).bodySmall.override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            FlutterLibTheme.of(
                                                                  context,
                                                                )
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFF16A34A),
                                                      fontSize: 12.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontStyle:
                                                          FlutterLibTheme.of(
                                                            context,
                                                          ).bodySmall.fontStyle,
                                                    ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            FFButtonWidget(
                                              onPressed: () {
                                                print('Button pressed ...');
                                              },
                                              text: 'View',
                                              options: FFButtonOptions(
                                                height: 32.0,
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      12.0,
                                                      6.0,
                                                      12.0,
                                                      6.0,
                                                    ),
                                                iconPadding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                    ),
                                                color: Color(0xFFF9FAFB),
                                                textStyle:
                                                    FlutterLibTheme.of(
                                                      context,
                                                    ).bodySmall.override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterLibTheme.of(
                                                                  context,
                                                                )
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFF6B7280),
                                                      fontSize: 12.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterLibTheme.of(
                                                            context,
                                                          ).bodySmall.fontStyle,
                                                    ),
                                                elevation: 0.0,
                                                borderSide: BorderSide(
                                                  color: Color(0xFFE5E7EB),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                            ),
                                            FFButtonWidget(
                                              onPressed: () {
                                                print('Button pressed ...');
                                              },
                                              text: 'Approve',
                                              options: FFButtonOptions(
                                                height: 32.0,
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      12.0,
                                                      6.0,
                                                      12.0,
                                                      6.0,
                                                    ),
                                                iconPadding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                    ),
                                                color: Color(0xFFF0FDF4),
                                                textStyle:
                                                    FlutterLibTheme.of(
                                                      context,
                                                    ).bodySmall.override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterLibTheme.of(
                                                                  context,
                                                                )
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFF16A34A),
                                                      fontSize: 12.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterLibTheme.of(
                                                            context,
                                                          ).bodySmall.fontStyle,
                                                    ),
                                                elevation: 0.0,
                                                borderSide: BorderSide(
                                                  color: Color(0xFF16A34A),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                            ),
                                            FFButtonWidget(
                                              onPressed: () {
                                                print('Button pressed ...');
                                              },
                                              text: 'Reject',
                                              options: FFButtonOptions(
                                                height: 32.0,
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      12.0,
                                                      6.0,
                                                      12.0,
                                                      6.0,
                                                    ),
                                                iconPadding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                    ),
                                                color: Color(0xFFFEF2F2),
                                                textStyle:
                                                    FlutterLibTheme.of(
                                                      context,
                                                    ).bodySmall.override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterLibTheme.of(
                                                                  context,
                                                                )
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFFDC2626),
                                                      fontSize: 12.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterLibTheme.of(
                                                            context,
                                                          ).bodySmall.fontStyle,
                                                    ),
                                                elevation: 0.0,
                                                borderSide: BorderSide(
                                                  color: Color(0xFFDC2626),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 8.0)),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Divider(thickness: 1.0, color: Color(0xFFF1F5F9)),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                  24.0,
                                  16.0,
                                  24.0,
                                  16.0,
                                ),
                                child: Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Color(0xFFF1F5F9),
                                      width: 0.0,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          '#SUB-002',
                                          style: FlutterLibTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight: FontWeight.w500,
                                                  fontStyle: FlutterLibTheme.of(
                                                    context,
                                                  ).bodyMedium.fontStyle,
                                                ),
                                                color: Color(0xFF1A1A1A),
                                                fontSize: 14.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w500,
                                                fontStyle: FlutterLibTheme.of(
                                                  context,
                                                ).bodyMedium.fontStyle,
                                              ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Text(
                                          'Sarah Johnson',
                                          style: FlutterLibTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterLibTheme.of(
                                                        context,
                                                      ).bodyMedium.fontWeight,
                                                  fontStyle: FlutterLibTheme.of(
                                                    context,
                                                  ).bodyMedium.fontStyle,
                                                ),
                                                color: Color(0xFF1A1A1A),
                                                fontSize: 14.0,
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
                                      Expanded(
                                        child: Text(
                                          '2025-01-14',
                                          style: FlutterLibTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterLibTheme.of(
                                                        context,
                                                      ).bodyMedium.fontWeight,
                                                  fontStyle: FlutterLibTheme.of(
                                                    context,
                                                  ).bodyMedium.fontStyle,
                                                ),
                                                color: Color(0xFF6B7280),
                                                fontSize: 14.0,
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
                                      Expanded(
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                0.0,
                                                0.0,
                                                22.0,
                                                0.0,
                                              ),
                                          child: Container(
                                            width: 80.0,
                                            decoration: BoxDecoration(
                                              color: Color(0xFFFEF3C7),
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            child: Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    12.0,
                                                    6.0,
                                                    12.0,
                                                    6.0,
                                                  ),
                                              child: Text(
                                                'Pending',
                                                textAlign: TextAlign.center,
                                                style:
                                                    FlutterLibTheme.of(
                                                      context,
                                                    ).bodySmall.override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            FlutterLibTheme.of(
                                                                  context,
                                                                )
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFFD97706),
                                                      fontSize: 12.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontStyle:
                                                          FlutterLibTheme.of(
                                                            context,
                                                          ).bodySmall.fontStyle,
                                                    ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            FFButtonWidget(
                                              onPressed: () {
                                                print('Button pressed ...');
                                              },
                                              text: 'View',
                                              options: FFButtonOptions(
                                                height: 32.0,
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      12.0,
                                                      6.0,
                                                      12.0,
                                                      6.0,
                                                    ),
                                                iconPadding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                    ),
                                                color: Color(0xFFF9FAFB),
                                                textStyle:
                                                    FlutterLibTheme.of(
                                                      context,
                                                    ).bodySmall.override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterLibTheme.of(
                                                                  context,
                                                                )
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFF6B7280),
                                                      fontSize: 12.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterLibTheme.of(
                                                            context,
                                                          ).bodySmall.fontStyle,
                                                    ),
                                                elevation: 0.0,
                                                borderSide: BorderSide(
                                                  color: Color(0xFFE5E7EB),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                            ),
                                            FFButtonWidget(
                                              onPressed: () {
                                                print('Button pressed ...');
                                              },
                                              text: 'Approve',
                                              options: FFButtonOptions(
                                                height: 32.0,
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      12.0,
                                                      6.0,
                                                      12.0,
                                                      6.0,
                                                    ),
                                                iconPadding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                    ),
                                                color: Color(0xFFF0FDF4),
                                                textStyle:
                                                    FlutterLibTheme.of(
                                                      context,
                                                    ).bodySmall.override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterLibTheme.of(
                                                                  context,
                                                                )
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFF16A34A),
                                                      fontSize: 12.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterLibTheme.of(
                                                            context,
                                                          ).bodySmall.fontStyle,
                                                    ),
                                                elevation: 0.0,
                                                borderSide: BorderSide(
                                                  color: Color(0xFF16A34A),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                            ),
                                            FFButtonWidget(
                                              onPressed: () {
                                                print('Button pressed ...');
                                              },
                                              text: 'Reject',
                                              options: FFButtonOptions(
                                                height: 32.0,
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      12.0,
                                                      6.0,
                                                      12.0,
                                                      6.0,
                                                    ),
                                                iconPadding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                    ),
                                                color: Color(0xFFFEF2F2),
                                                textStyle:
                                                    FlutterLibTheme.of(
                                                      context,
                                                    ).bodySmall.override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterLibTheme.of(
                                                                  context,
                                                                )
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFFDC2626),
                                                      fontSize: 12.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterLibTheme.of(
                                                            context,
                                                          ).bodySmall.fontStyle,
                                                    ),
                                                elevation: 0.0,
                                                borderSide: BorderSide(
                                                  color: Color(0xFFDC2626),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 8.0)),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Divider(thickness: 1.0, color: Color(0xFFF1F5F9)),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                  24.0,
                                  16.0,
                                  24.0,
                                  16.0,
                                ),
                                child: Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Color(0xFFF1F5F9),
                                      width: 0.0,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          '#SUB-003',
                                          style: FlutterLibTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight: FontWeight.w500,
                                                  fontStyle: FlutterLibTheme.of(
                                                    context,
                                                  ).bodyMedium.fontStyle,
                                                ),
                                                color: Color(0xFF1A1A1A),
                                                fontSize: 14.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w500,
                                                fontStyle: FlutterLibTheme.of(
                                                  context,
                                                ).bodyMedium.fontStyle,
                                              ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Text(
                                          'Mike Davis',
                                          style: FlutterLibTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterLibTheme.of(
                                                        context,
                                                      ).bodyMedium.fontWeight,
                                                  fontStyle: FlutterLibTheme.of(
                                                    context,
                                                  ).bodyMedium.fontStyle,
                                                ),
                                                color: Color(0xFF1A1A1A),
                                                fontSize: 14.0,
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
                                      Expanded(
                                        child: Text(
                                          '2025-01-13',
                                          style: FlutterLibTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterLibTheme.of(
                                                        context,
                                                      ).bodyMedium.fontWeight,
                                                  fontStyle: FlutterLibTheme.of(
                                                    context,
                                                  ).bodyMedium.fontStyle,
                                                ),
                                                color: Color(0xFF6B7280),
                                                fontSize: 14.0,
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
                                      Expanded(
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                0.0,
                                                0.0,
                                                22.0,
                                                0.0,
                                              ),
                                          child: Container(
                                            width: 80.0,
                                            decoration: BoxDecoration(
                                              color: Color(0xFFFEF2F2),
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            child: Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    12.0,
                                                    6.0,
                                                    12.0,
                                                    6.0,
                                                  ),
                                              child: Text(
                                                'Rejected',
                                                textAlign: TextAlign.center,
                                                style:
                                                    FlutterLibTheme.of(
                                                      context,
                                                    ).bodySmall.override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            FlutterLibTheme.of(
                                                                  context,
                                                                )
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFFDC2626),
                                                      fontSize: 12.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontStyle:
                                                          FlutterLibTheme.of(
                                                            context,
                                                          ).bodySmall.fontStyle,
                                                    ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            FFButtonWidget(
                                              onPressed: () {
                                                print('Button pressed ...');
                                              },
                                              text: 'View',
                                              options: FFButtonOptions(
                                                height: 32.0,
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      12.0,
                                                      6.0,
                                                      12.0,
                                                      6.0,
                                                    ),
                                                iconPadding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                    ),
                                                color: Color(0xFFF9FAFB),
                                                textStyle:
                                                    FlutterLibTheme.of(
                                                      context,
                                                    ).bodySmall.override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterLibTheme.of(
                                                                  context,
                                                                )
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFF6B7280),
                                                      fontSize: 12.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterLibTheme.of(
                                                            context,
                                                          ).bodySmall.fontStyle,
                                                    ),
                                                elevation: 0.0,
                                                borderSide: BorderSide(
                                                  color: Color(0xFFE5E7EB),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                            ),
                                            FFButtonWidget(
                                              onPressed: () {
                                                print('Button pressed ...');
                                              },
                                              text: 'Approve',
                                              options: FFButtonOptions(
                                                height: 32.0,
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      12.0,
                                                      6.0,
                                                      12.0,
                                                      6.0,
                                                    ),
                                                iconPadding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                    ),
                                                color: Color(0xFFF0FDF4),
                                                textStyle:
                                                    FlutterLibTheme.of(
                                                      context,
                                                    ).bodySmall.override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterLibTheme.of(
                                                                  context,
                                                                )
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFF16A34A),
                                                      fontSize: 12.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterLibTheme.of(
                                                            context,
                                                          ).bodySmall.fontStyle,
                                                    ),
                                                elevation: 0.0,
                                                borderSide: BorderSide(
                                                  color: Color(0xFF16A34A),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                            ),
                                            FFButtonWidget(
                                              onPressed: () {
                                                print('Button pressed ...');
                                              },
                                              text: 'Reject',
                                              options: FFButtonOptions(
                                                height: 32.0,
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      12.0,
                                                      6.0,
                                                      12.0,
                                                      6.0,
                                                    ),
                                                iconPadding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                    ),
                                                color: Color(0xFFFEF2F2),
                                                textStyle:
                                                    FlutterLibTheme.of(
                                                      context,
                                                    ).bodySmall.override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterLibTheme.of(
                                                                  context,
                                                                )
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFFDC2626),
                                                      fontSize: 12.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterLibTheme.of(
                                                            context,
                                                          ).bodySmall.fontStyle,
                                                    ),
                                                elevation: 0.0,
                                                borderSide: BorderSide(
                                                  color: Color(0xFFDC2626),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 8.0)),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Divider(thickness: 1.0, color: Color(0xFFF1F5F9)),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                  24.0,
                                  16.0,
                                  24.0,
                                  16.0,
                                ),
                                child: Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Color(0xFFF1F5F9),
                                      width: 0.0,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          '#SUB-004',
                                          style: FlutterLibTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight: FontWeight.w500,
                                                  fontStyle: FlutterLibTheme.of(
                                                    context,
                                                  ).bodyMedium.fontStyle,
                                                ),
                                                color: Color(0xFF1A1A1A),
                                                fontSize: 14.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w500,
                                                fontStyle: FlutterLibTheme.of(
                                                  context,
                                                ).bodyMedium.fontStyle,
                                              ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Text(
                                          'Emily Chen',
                                          style: FlutterLibTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterLibTheme.of(
                                                        context,
                                                      ).bodyMedium.fontWeight,
                                                  fontStyle: FlutterLibTheme.of(
                                                    context,
                                                  ).bodyMedium.fontStyle,
                                                ),
                                                color: Color(0xFF1A1A1A),
                                                fontSize: 14.0,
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
                                      Expanded(
                                        child: Text(
                                          '2024-01-12',
                                          style: FlutterLibTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterLibTheme.of(
                                                        context,
                                                      ).bodyMedium.fontWeight,
                                                  fontStyle: FlutterLibTheme.of(
                                                    context,
                                                  ).bodyMedium.fontStyle,
                                                ),
                                                color: Color(0xFF6B7280),
                                                fontSize: 14.0,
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
                                      Expanded(
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                0.0,
                                                0.0,
                                                22.0,
                                                0.0,
                                              ),
                                          child: Container(
                                            width: 80.0,
                                            decoration: BoxDecoration(
                                              color: Color(0xFFFEF3C7),
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            child: Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    12.0,
                                                    6.0,
                                                    12.0,
                                                    6.0,
                                                  ),
                                              child: Text(
                                                'Pending',
                                                textAlign: TextAlign.center,
                                                style:
                                                    FlutterLibTheme.of(
                                                      context,
                                                    ).bodySmall.override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            FlutterLibTheme.of(
                                                                  context,
                                                                )
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFFD97706),
                                                      fontSize: 12.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontStyle:
                                                          FlutterLibTheme.of(
                                                            context,
                                                          ).bodySmall.fontStyle,
                                                    ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            FFButtonWidget(
                                              onPressed: () {
                                                print('Button pressed ...');
                                              },
                                              text: 'View',
                                              options: FFButtonOptions(
                                                height: 32.0,
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      12.0,
                                                      6.0,
                                                      12.0,
                                                      6.0,
                                                    ),
                                                iconPadding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                    ),
                                                color: Color(0xFFF9FAFB),
                                                textStyle:
                                                    FlutterLibTheme.of(
                                                      context,
                                                    ).bodySmall.override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterLibTheme.of(
                                                                  context,
                                                                )
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFF6B7280),
                                                      fontSize: 12.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterLibTheme.of(
                                                            context,
                                                          ).bodySmall.fontStyle,
                                                    ),
                                                elevation: 0.0,
                                                borderSide: BorderSide(
                                                  color: Color(0xFFE5E7EB),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                            ),
                                            FFButtonWidget(
                                              onPressed: () {
                                                print('Button pressed ...');
                                              },
                                              text: 'Approve',
                                              options: FFButtonOptions(
                                                height: 32.0,
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      12.0,
                                                      6.0,
                                                      12.0,
                                                      6.0,
                                                    ),
                                                iconPadding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                    ),
                                                color: Color(0xFFF0FDF4),
                                                textStyle:
                                                    FlutterLibTheme.of(
                                                      context,
                                                    ).bodySmall.override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterLibTheme.of(
                                                                  context,
                                                                )
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFF16A34A),
                                                      fontSize: 12.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterLibTheme.of(
                                                            context,
                                                          ).bodySmall.fontStyle,
                                                    ),
                                                elevation: 0.0,
                                                borderSide: BorderSide(
                                                  color: Color(0xFF16A34A),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                            ),
                                            FFButtonWidget(
                                              onPressed: () {
                                                print('Button pressed ...');
                                              },
                                              text: 'Reject',
                                              options: FFButtonOptions(
                                                height: 32.0,
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      12.0,
                                                      6.0,
                                                      12.0,
                                                      6.0,
                                                    ),
                                                iconPadding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                    ),
                                                color: Color(0xFFFEF2F2),
                                                textStyle:
                                                    FlutterLibTheme.of(
                                                      context,
                                                    ).bodySmall.override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterLibTheme.of(
                                                                  context,
                                                                )
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFFDC2626),
                                                      fontSize: 12.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterLibTheme.of(
                                                            context,
                                                          ).bodySmall.fontStyle,
                                                    ),
                                                elevation: 0.0,
                                                borderSide: BorderSide(
                                                  color: Color(0xFFDC2626),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 8.0)),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Divider(thickness: 1.0, color: Color(0xFFF1F5F9)),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                  24.0,
                                  16.0,
                                  24.0,
                                  16.0,
                                ),
                                child: Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Color(0xFFF1F5F9),
                                      width: 0.0,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          '#SUB-005',
                                          style: FlutterLibTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight: FontWeight.w500,
                                                  fontStyle: FlutterLibTheme.of(
                                                    context,
                                                  ).bodyMedium.fontStyle,
                                                ),
                                                color: Color(0xFF1A1A1A),
                                                fontSize: 14.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w500,
                                                fontStyle: FlutterLibTheme.of(
                                                  context,
                                                ).bodyMedium.fontStyle,
                                              ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Text(
                                          'Alex Rodriguez',
                                          style: FlutterLibTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterLibTheme.of(
                                                        context,
                                                      ).bodyMedium.fontWeight,
                                                  fontStyle: FlutterLibTheme.of(
                                                    context,
                                                  ).bodyMedium.fontStyle,
                                                ),
                                                color: Color(0xFF1A1A1A),
                                                fontSize: 14.0,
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
                                      Expanded(
                                        child: Text(
                                          '2024-01-11',
                                          style: FlutterLibTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterLibTheme.of(
                                                        context,
                                                      ).bodyMedium.fontWeight,
                                                  fontStyle: FlutterLibTheme.of(
                                                    context,
                                                  ).bodyMedium.fontStyle,
                                                ),
                                                color: Color(0xFF6B7280),
                                                fontSize: 14.0,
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
                                      Expanded(
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                0.0,
                                                0.0,
                                                22.0,
                                                0.0,
                                              ),
                                          child: Container(
                                            width: 80.0,
                                            decoration: BoxDecoration(
                                              color: Color(0xFFFEF3C7),
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            child: Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    12.0,
                                                    6.0,
                                                    12.0,
                                                    6.0,
                                                  ),
                                              child: Text(
                                                'Pending',
                                                textAlign: TextAlign.center,
                                                style:
                                                    FlutterLibTheme.of(
                                                      context,
                                                    ).bodySmall.override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            FlutterLibTheme.of(
                                                                  context,
                                                                )
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFFD97706),
                                                      fontSize: 12.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontStyle:
                                                          FlutterLibTheme.of(
                                                            context,
                                                          ).bodySmall.fontStyle,
                                                    ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            FFButtonWidget(
                                              onPressed: () {
                                                print('Button pressed ...');
                                              },
                                              text: 'View',
                                              options: FFButtonOptions(
                                                height: 32.0,
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      12.0,
                                                      6.0,
                                                      12.0,
                                                      6.0,
                                                    ),
                                                iconPadding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                    ),
                                                color: Color(0xFFF9FAFB),
                                                textStyle:
                                                    FlutterLibTheme.of(
                                                      context,
                                                    ).bodySmall.override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterLibTheme.of(
                                                                  context,
                                                                )
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFF6B7280),
                                                      fontSize: 12.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterLibTheme.of(
                                                            context,
                                                          ).bodySmall.fontStyle,
                                                    ),
                                                elevation: 0.0,
                                                borderSide: BorderSide(
                                                  color: Color(0xFFE5E7EB),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                            ),
                                            FFButtonWidget(
                                              onPressed: () {
                                                print('Button pressed ...');
                                              },
                                              text: 'Approve',
                                              options: FFButtonOptions(
                                                height: 32.0,
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      12.0,
                                                      6.0,
                                                      12.0,
                                                      6.0,
                                                    ),
                                                iconPadding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                    ),
                                                color: Color(0xFFF0FDF4),
                                                textStyle:
                                                    FlutterLibTheme.of(
                                                      context,
                                                    ).bodySmall.override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterLibTheme.of(
                                                                  context,
                                                                )
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFF16A34A),
                                                      fontSize: 12.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterLibTheme.of(
                                                            context,
                                                          ).bodySmall.fontStyle,
                                                    ),
                                                elevation: 0.0,
                                                borderSide: BorderSide(
                                                  color: Color(0xFF16A34A),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                            ),
                                            FFButtonWidget(
                                              onPressed: () {
                                                print('Button pressed ...');
                                              },
                                              text: 'Reject',
                                              options: FFButtonOptions(
                                                height: 32.0,
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      12.0,
                                                      6.0,
                                                      12.0,
                                                      6.0,
                                                    ),
                                                iconPadding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                      0.0,
                                                    ),
                                                color: Color(0xFFFEF2F2),
                                                textStyle:
                                                    FlutterLibTheme.of(
                                                      context,
                                                    ).bodySmall.override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterLibTheme.of(
                                                                  context,
                                                                )
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFFDC2626),
                                                      fontSize: 12.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterLibTheme.of(
                                                            context,
                                                          ).bodySmall.fontStyle,
                                                    ),
                                                elevation: 0.0,
                                                borderSide: BorderSide(
                                                  color: Color(0xFFDC2626),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 8.0)),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ].divide(SizedBox(height: 0.0)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ].divide(SizedBox(height: 24.0)).addToStart(SizedBox(height: 32.0)).addToEnd(SizedBox(height: 32.0)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
