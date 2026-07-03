import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'user_profile_details_model.dart';
export 'user_profile_details_model.dart';

class UserProfileDetailsWidget extends StatefulWidget {
  const UserProfileDetailsWidget({super.key});

  static String routeName = 'UserProfileDetails';
  static String routePath = 'userProfileDetails';

  @override
  State<UserProfileDetailsWidget> createState() =>
      _UserProfileDetailsWidgetState();
}

class _UserProfileDetailsWidgetState extends State<UserProfileDetailsWidget> {
  late UserProfileDetailsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => UserProfileDetailsModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  Widget _field(String label, String? value, {bool disabled = false}) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 16.0),
      child: TextFormField(
        initialValue: (value == null || value.isEmpty) ? '-' : value,
        readOnly: true,
        enabled: !disabled,
        style: FlutterFlowTheme.of(context).bodyMedium.override(
              font: GoogleFonts.inter(),
              color: disabled
                  ? FlutterFlowTheme.of(context).secondaryText
                  : FlutterFlowTheme.of(context).primaryText,
              letterSpacing: 0.0,
            ),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: FlutterFlowTheme.of(context).labelMedium.override(
                font: GoogleFonts.inter(),
                letterSpacing: 0.0,
              ),
          filled: true,
          fillColor: disabled
              ? FlutterFlowTheme.of(context).alternate
              : FlutterFlowTheme.of(context).secondaryBackground,
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: FlutterFlowTheme.of(context).alternate,
              width: 1.0,
            ),
            borderRadius: BorderRadius.circular(12.0),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: FlutterFlowTheme.of(context).primary,
              width: 1.0,
            ),
            borderRadius: BorderRadius.circular(12.0),
          ),
          disabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: FlutterFlowTheme.of(context).alternate,
              width: 1.0,
            ),
            borderRadius: BorderRadius.circular(12.0),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
      appBar: AppBar(
        backgroundColor: FlutterFlowTheme.of(context).primary,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: Text(
          'My Profile Details',
          style: FlutterFlowTheme.of(context).headlineMedium.override(
                font: GoogleFonts.interTight(fontWeight: FontWeight.bold),
                color: Colors.white,
                fontSize: 22.0,
                letterSpacing: 0.0,
              ),
        ),
        centerTitle: true,
        elevation: 2.0,
      ),
      body: SafeArea(
        top: true,
        child: FutureBuilder<List<UsersRow>>(
          future: UsersTable().querySingleRow(
            queryFn: (q) => q.eqOrNull('uid', currentUserUid),
          ),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return Center(
                child: SizedBox(
                  width: 50.0,
                  height: 50.0,
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      FlutterFlowTheme.of(context).primary,
                    ),
                  ),
                ),
              );
            }
            final rows = snapshot.data!;
            final user = rows.isNotEmpty ? rows.first : null;

            final createdDate =
                user?.accountCreatedDate ?? user?.createdTime;

            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _field('First Name', user?.firstName),
                    _field('Surname', user?.surname),
                    _field('Display Name', user?.displayName),
                    _field('Email', user?.email),
                    _field('Cell Number', user?.cellNumber ?? user?.phoneNumber),
                    _field('ID Number', user?.iDNumber),
                    _field('Home Town', user?.homeTown),
                    _field('Vehicle Registration', user?.vehicleRegistration),
                    _field('Bank Name', user?.bankName),
                    _field('Branch Code', user?.branchCode),
                    _field('Account Holder Name', user?.accHolderName),
                    _field('Account Number', user?.accountNumber),
                    _field('PayPal Pay Me Link', user?.paypalPayMeLink),
                    _field('Rides Completed', user?.ridesCompleted),
                    _field(
                        'Rating', user?.rating != null ? '${user!.rating}' : null),
                    _field('Registration Paid',
                        (user?.isSignupPaid ?? false) ? 'Yes' : 'No'),
                    _field(
                      'Account Created Date',
                      createdDate != null
                          ? dateTimeFormat('yMMMd', createdDate)
                          : null,
                      disabled: true,
                    ),
                    const SizedBox(height: 8.0),
                    FFButtonWidget(
                      onPressed: () async {
                        context.pushNamed(MyCreatedRidesWidget.routeName);
                      },
                      text: 'My Created Rides',
                      options: FFButtonOptions(
                        width: double.infinity,
                        height: 52.0,
                        color: FlutterFlowTheme.of(context).primary,
                        textStyle:
                            FlutterFlowTheme.of(context).titleSmall.override(
                                  font: GoogleFonts.interTight(
                                      fontWeight: FontWeight.w600),
                                  color: Colors.white,
                                  letterSpacing: 0.0,
                                ),
                        elevation: 2.0,
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                    const SizedBox(height: 12.0),
                    FFButtonWidget(
                      onPressed: () async {
                        context.pushNamed(MyRequestedRidesWidget.routeName);
                      },
                      text: 'My Requested Rides',
                      options: FFButtonOptions(
                        width: double.infinity,
                        height: 52.0,
                        color: FlutterFlowTheme.of(context).secondary,
                        textStyle:
                            FlutterFlowTheme.of(context).titleSmall.override(
                                  font: GoogleFonts.interTight(
                                      fontWeight: FontWeight.w600),
                                  color: Colors.white,
                                  letterSpacing: 0.0,
                                ),
                        elevation: 2.0,
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
