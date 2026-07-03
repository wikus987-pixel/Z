import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'available_rides_screen_model.dart';
export 'available_rides_screen_model.dart';

class AvailableRidesScreenWidget extends StatefulWidget {
  const AvailableRidesScreenWidget({
    super.key,
    this.selectedRideId,
  });

  final int? selectedRideId;

  static String routeName = 'available_Rides_Screen';
  static String routePath = 'available_Rides_Screen';

  @override
  State<AvailableRidesScreenWidget> createState() =>
      _AvailableRidesScreenWidgetState();
}

class _AvailableRidesScreenWidgetState
    extends State<AvailableRidesScreenWidget> {
  late AvailableRidesScreenModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final TextEditingController _fromController = TextEditingController();
  final TextEditingController _toController = TextEditingController();
  String _fromQuery = '';
  String _toQuery = '';

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AvailableRidesScreenModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _fromController.dispose();
    _toController.dispose();
    _model.dispose();
    super.dispose();
  }

  bool _isBookable(String? status) {
    final s = (status ?? 'Open').toLowerCase();
    return !(s == 'completed' ||
        s == 'closed' ||
        s == 'booked' ||
        s == 'fully booked' ||
        s == 'fullybooked');
  }

  @override
  Widget build(BuildContext context) {
    return Title(
      title: 'available_Rides_Screen',
      color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
          FocusManager.instance.primaryFocus?.unfocus();
        },
        child: Scaffold(
          key: scaffoldKey,
          backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
          appBar: AppBar(
            backgroundColor: FlutterFlowTheme.of(context).primary,
            automaticallyImplyLeading: false,
            title: Align(
              alignment: AlignmentDirectional(0.0, 0.0),
              child: Text(
                'Available Rides',
                style: FlutterFlowTheme.of(context).headlineMedium.override(
                      font: GoogleFonts.interTight(
                        fontWeight:
                            FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                      ),
                      color: FlutterFlowTheme.of(context).warning,
                      fontSize: 40.0,
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                    ),
              ),
            ),
            actions: [],
            centerTitle: false,
            elevation: 2.0,
          ),
          body: SafeArea(
            top: true,
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(
                      16.0, 12.0, 16.0, 4.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _fromController,
                          onChanged: (v) =>
                              safeSetState(() => _fromQuery = v.trim().toLowerCase()),
                          decoration: InputDecoration(
                            isDense: true,
                            labelText: 'From',
                            prefixIcon: const Icon(Icons.my_location, size: 18.0),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                          ),
                          style: FlutterFlowTheme.of(context).bodyMedium,
                        ),
                      ),
                      const SizedBox(width: 8.0),
                      Expanded(
                        child: TextFormField(
                          controller: _toController,
                          onChanged: (v) =>
                              safeSetState(() => _toQuery = v.trim().toLowerCase()),
                          decoration: InputDecoration(
                            isDense: true,
                            labelText: 'To',
                            prefixIcon: const Icon(Icons.place, size: 18.0),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                          ),
                          style: FlutterFlowTheme.of(context).bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: StreamBuilder<List<RidesRow>>(
                    stream: SupaFlow.client
                        .from('rides')
                        .stream(primaryKey: ['id'])
                        .order('departure_time')
                        .map((rows) => rows.map((r) => RidesRow(r)).toList()),
                    builder: (context, snapshot) {
                      if (snapshot.hasError) {
                        return Center(
                          child: Text(
                            'Could not load rides. Please try again.',
                            style: FlutterFlowTheme.of(context).bodyMedium,
                          ),
                        );
                      }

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

                      final allRides = snapshot.data!;
                      final rides = allRides.where((r) {
                        if (!_isBookable(r.rideStatus)) return false;
                        if ((r.seatsAvailable ?? 0) <= 0) return false;
                        final dep =
                            (r.departureLocation ?? '').toLowerCase();
                        final arr =
                            (r.arrivalLocation ?? '').toLowerCase();
                        final matchFrom =
                            _fromQuery.isEmpty || dep.contains(_fromQuery);
                        final matchTo =
                            _toQuery.isEmpty || arr.contains(_toQuery);
                        return matchFrom && matchTo;
                      }).toList();

                      if (rides.isEmpty) {
                        return Center(
                          child: Text(
                            (_fromQuery.isNotEmpty || _toQuery.isNotEmpty)
                                ? 'No rides match your search.'
                                : 'No rides available yet.',
                            style: FlutterFlowTheme.of(context).bodyLarge,
                          ),
                        );
                      }

                      return ListView.separated(
                        padding: const EdgeInsets.all(16.0),
                        itemCount: rides.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(height: 12.0),
                        itemBuilder: (context, index) {
                          final ride = rides[index];
                          return _RideListCard(
                            ride: ride,
                            onTap: () {
                              context.pushNamed(
                                RideDetailsScreenWidget.routeName,
                                extra: <String, dynamic>{
                                  'selectedRide': ride,
                                },
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 16.0),
                  child: FFButtonWidget(
                    onPressed: () async {
                      context.safePop();
                    },
                    text: 'Back',
                    options: FFButtonOptions(
                      height: 40.0,
                      padding: EdgeInsetsDirectional.fromSTEB(
                          16.0, 0.0, 16.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: FlutterFlowTheme.of(context).primary,
                      textStyle:
                          FlutterFlowTheme.of(context).titleSmall.override(
                                font: GoogleFonts.interTight(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                                color: Colors.white,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .fontStyle,
                              ),
                      elevation: 0.0,
                      borderRadius: BorderRadius.circular(8.0),
                    ),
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

class _RideListCard extends StatelessWidget {
  const _RideListCard({
    required this.ride,
    required this.onTap,
  });

  final RidesRow ride;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).alternate,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).alternate,
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                FlutterFlowTheme.of(context).primary,
                FlutterFlowTheme.of(context).secondary,
              ],
              stops: const [0.0, 1.0],
              begin: const AlignmentDirectional(0.0, -1.0),
              end: const AlignmentDirectional(0, 1.0),
            ),
            borderRadius: BorderRadius.circular(22.0),
            border: Border.all(
              color: const Color(0xFF010094),
              width: 5.0,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            valueOrDefault<String>(
                              ride.departureLocation,
                              'Departure Town',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .titleMedium
                                .override(
                                  font: GoogleFonts.interTight(
                                      fontWeight: FontWeight.w600),
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          Text(
                            dateTimeFormat(
                              'd/M h:mm a',
                              ride.departureTime,
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodySmall
                                .override(
                                  font: GoogleFonts.inter(),
                                  color:
                                      FlutterFlowTheme.of(context).warning,
                                ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.east_rounded,
                      color: Colors.white,
                      size: 20.0,
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            valueOrDefault<String>(
                              ride.arrivalLocation,
                              'Arrival Town',
                            ),
                            textAlign: TextAlign.end,
                            style: FlutterFlowTheme.of(context)
                                .titleMedium
                                .override(
                                  font: GoogleFonts.interTight(
                                      fontWeight: FontWeight.w600),
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                          ),
                          Text(
                            dateTimeFormat(
                              'd/M h:mm a',
                              ride.arrivalTime,
                            ),
                            textAlign: TextAlign.end,
                            style: FlutterFlowTheme.of(context)
                                .bodySmall
                                .override(
                                  font: GoogleFonts.inter(),
                                  color:
                                      FlutterFlowTheme.of(context).warning,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.event_seat_rounded,
                          color: Colors.white,
                          size: 16.0,
                        ),
                        const SizedBox(width: 4.0),
                        Text(
                          '${ride.seatsAvailable ?? 0} seats left',
                          style: FlutterFlowTheme.of(context)
                              .labelSmall
                              .override(
                                font: GoogleFonts.inter(
                                  fontWeight: FontWeight.bold,
                                ),
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    ),
                    Text(
                      'R${functions.addMarkup(ride.pricePerSeat ?? 0.0, 1)} / seat',
                      style: FlutterFlowTheme.of(context).titleSmall.override(
                            font: GoogleFonts.interTight(
                              fontWeight: FontWeight.bold,
                            ),
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: functions.rideStatusColor(ride.rideStatus),
                        borderRadius: BorderRadius.circular(9999.0),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8.0,
                        vertical: 3.0,
                      ),
                      child: Text(
                        valueOrDefault<String>(ride.rideStatus, 'Open'),
                        style: FlutterFlowTheme.of(context).labelSmall.override(
                              font: GoogleFonts.inter(
                                fontWeight: FontWeight.bold,
                              ),
                              color: Colors.white,
                              fontSize: 10.0,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                    InkWell(
                      onTap: onTap,
                      child: Icon(
                        Icons.arrow_forward,
                        color: FlutterFlowTheme.of(context).primary,
                        size: 40.0,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}