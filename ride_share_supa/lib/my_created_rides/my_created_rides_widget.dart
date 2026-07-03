import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'my_created_rides_model.dart';
export 'my_created_rides_model.dart';

class MyCreatedRidesWidget extends StatefulWidget {
  const MyCreatedRidesWidget({super.key});

  static String routeName = 'MyCreatedRides';
  static String routePath = 'myCreatedRides';

  @override
  State<MyCreatedRidesWidget> createState() => _MyCreatedRidesWidgetState();
}

class _MyCreatedRidesWidgetState extends State<MyCreatedRidesWidget> {
  late MyCreatedRidesModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  late Future<List<RidesRow>> _ridesFuture;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MyCreatedRidesModel());
    _ridesFuture = _fetchRides();
  }

  Future<List<RidesRow>> _fetchRides() => RidesTable().queryRows(
        queryFn: (q) => q.eqOrNull('CreatedBy', currentUserUid),
      );

  void _refresh() {
    safeSetState(() {
      _ridesFuture = _fetchRides();
    });
  }

  Future<void> _completeRide(RidesRow ride) async {
    final confirmed = await showDialog<bool>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            title: const Text('Complete this trip?'),
            content: const Text(
                'This marks the ride as Completed. It will no longer appear on Available Rides, and it will show in the admin Completed Rides list for driver payment.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, true),
                child: const Text('Complete'),
              ),
            ],
          ),
        ) ??
        false;
    if (!confirmed) return;

    await RidesTable().update(
      data: {'RideStatus': 'Completed'},
      matchingRows: (q) => q.eq('id', ride.id),
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Ride marked as Completed.')),
    );
    _refresh();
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
          'My Created Rides',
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
        child: FutureBuilder<List<RidesRow>>(
          future: _ridesFuture,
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
            final rides = snapshot.data!;
            if (rides.isEmpty) {
              return Center(
                child: Text(
                  'You have not created any rides yet.',
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.inter(),
                        letterSpacing: 0.0,
                      ),
                ),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: rides.length,
              itemBuilder: (context, index) {
                final ride = rides[index];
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              '${ride.departureLocation ?? '-'} → ${ride.arrivalLocation ?? '-'}',
                              style: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .override(
                                    font: GoogleFonts.interTight(
                                        fontWeight: FontWeight.w600),
                                    letterSpacing: 0.0,
                                  ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10.0, vertical: 4.0),
                            decoration: BoxDecoration(
                              color: functions
                                  .rideStatusColor(ride.rideStatus),
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                            child: Text(
                              ride.rideStatus ?? 'Open',
                              style: FlutterFlowTheme.of(context)
                                  .labelSmall
                                  .override(
                                    font: GoogleFonts.inter(
                                        fontWeight: FontWeight.bold),
                                    color: Colors.white,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ),
                        ],
                      ),
                      if (ride.departureTime != null)
                        _line(Icons.schedule,
                            'Departs: ${dateTimeFormat("d/M/y H:mm", ride.departureTime)}'),
                      if (ride.arrivalTime != null)
                        _line(Icons.flag,
                            'Arrives: ${dateTimeFormat("d/M/y H:mm", ride.arrivalTime)}'),
                      _line(Icons.event_seat,
                          'Seats available: ${ride.seatsAvailable ?? 0}'),
                      _line(Icons.attach_money,
                          'Price per seat: R${(ride.pricePerSeat ?? 0).toStringAsFixed(2)}'),
                      if ((ride.additionalComments ?? '').isNotEmpty)
                        _line(Icons.notes, ride.additionalComments!),
                      if ((ride.rideStatus ?? '') != 'Completed')
                        Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                              0.0, 12.0, 0.0, 0.0),
                          child: SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: () => _completeRide(ride),
                              icon: const Icon(Icons.check_circle_outline,
                                  color: Colors.white, size: 18.0),
                              label: const Text('Complete Trip'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    FlutterFlowTheme.of(context).success,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                    vertical: 12.0),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                              ),
                            ),
                          ),
                        ),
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
