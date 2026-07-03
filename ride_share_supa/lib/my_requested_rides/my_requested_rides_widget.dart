import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'my_requested_rides_model.dart';
export 'my_requested_rides_model.dart';

class MyRequestedRidesWidget extends StatefulWidget {
  const MyRequestedRidesWidget({super.key});

  static String routeName = 'MyRequestedRides';
  static String routePath = 'myRequestedRides';

  @override
  State<MyRequestedRidesWidget> createState() => _MyRequestedRidesWidgetState();
}

class _MyRequestedRidesWidgetState extends State<MyRequestedRidesWidget> {
  late MyRequestedRidesModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MyRequestedRidesModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  Widget _line(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(0.0, 4.0, 0.0, 0.0),
      child: Row(
        children: [
          Icon(icon,
              size: 18.0, color: FlutterFlowTheme.of(context).secondaryText),
          const SizedBox(width: 8.0),
          Expanded(
            child: Text(
              text,
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.inter(),
                    letterSpacing: 0.0,
                  ),
            ),
          ),
        ],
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
          'My Requested Rides',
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
        child: FutureBuilder<List<ReqRidesRow>>(
          future: ReqRidesTable().queryRows(
            queryFn: (q) => q.eqOrNull('RequestedBy', currentUserUid),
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
            final requests = snapshot.data!;
            if (requests.isEmpty) {
              return Center(
                child: Text(
                  'You have not requested any rides yet.',
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.inter(),
                        letterSpacing: 0.0,
                      ),
                ),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: requests.length,
              itemBuilder: (context, index) {
                final req = requests[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12.0),
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondaryBackground,
                    borderRadius: BorderRadius.circular(12.0),
                    border: Border.all(
                      color: FlutterFlowTheme.of(context).alternate,
                      width: 1.0,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${req.departureLocation ?? '-'} → ${req.arrivalLocation ?? '-'}',
                        style: FlutterFlowTheme.of(context)
                            .titleMedium
                            .override(
                              font: GoogleFonts.interTight(
                                  fontWeight: FontWeight.w600),
                              letterSpacing: 0.0,
                            ),
                      ),
                      if (req.departureTime != null)
                        _line(Icons.schedule,
                            'Departs: ${dateTimeFormat("d/M/y H:mm", req.departureTime)}'),
                      if (req.arrivalTime != null)
                        _line(Icons.flag,
                            'Arrives: ${dateTimeFormat("d/M/y H:mm", req.arrivalTime)}'),
                      _line(Icons.event_seat,
                          'Seats needed: ${req.seatsNeeded ?? '-'}'),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
