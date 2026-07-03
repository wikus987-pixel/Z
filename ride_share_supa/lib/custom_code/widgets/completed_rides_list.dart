// Automatic FlutterFlow imports
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

class CompletedRidesList extends StatefulWidget {
  const CompletedRidesList({
    super.key,
    this.width,
    this.height,
  });

  final double? width;
  final double? height;

  @override
  State<CompletedRidesList> createState() => _CompletedRidesListState();
}

class _CompletedRidesListState extends State<CompletedRidesList> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: StreamBuilder<List<RidesRow>>(
        stream: SupaFlow.client
            .from('rides')
            .stream(primaryKey: ['id'])
            .eq('RideStatus', 'Completed')
            .map((rows) => rows.map((r) => RidesRow(r)).toList()),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Error loading data'));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF4B39EF)),
            );
          }

          final rides = snapshot.data ?? [];

          if (rides.isEmpty) {
            return const Center(
              child: Text(
                'No completed rides yet.',
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
            );
          }

          return ListView.builder(
            padding: EdgeInsets.zero,
            itemCount: rides.length,
            itemBuilder: (context, index) {
              return CompletedRideCard(ride: rides[index]);
            },
          );
        },
      ),
    );
  }
}

class CompletedRideCard extends StatelessWidget {
  const CompletedRideCard({super.key, required this.ride});

  final RidesRow ride;

  @override
  Widget build(BuildContext context) {
    final basePrice = ride.pricePerSeat ?? 0.0;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF1F4F8), width: 1),
        boxShadow: const [
          BoxShadow(
            blurRadius: 4,
            color: Color(0x11000000),
            offset: Offset(0, 2),
          )
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${ride.departureLocation ?? '-'} → ${ride.arrivalLocation ?? '-'}',
              style: FlutterFlowTheme.of(context).titleMedium.override(
                    font: null,
                    color: FlutterFlowTheme.of(context).primaryText,
                    fontWeight: FontWeight.w600,
                  ),
            ),
            if (ride.departureTime != null)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  dateTimeFormat('d/M/y H:mm', ride.departureTime),
                  style: FlutterFlowTheme.of(context).bodySmall.override(
                        font: null,
                        color: FlutterFlowTheme.of(context).secondaryText,
                      ),
                ),
              ),
            const SizedBox(height: 8),
            // Seats booked (sum from PendingPayments) + driver payout.
            FutureBuilder<List<PendingPaymentsRow>>(
              future: PendingPaymentsTable().queryRows(
                queryFn: (q) => q.eqOrNull('ride_reference', ride.id),
              ),
              builder: (context, ppSnapshot) {
                final payments = ppSnapshot.data ?? [];
                final seatsBooked = payments.fold<int>(
                  0,
                  (sum, p) => sum + (p.seatsRequested ?? 0),
                );
                final driverPayout = basePrice * seatsBooked;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _infoRow(context, 'Base price / seat',
                        'R${basePrice.toStringAsFixed(2)}'),
                    _infoRow(context, 'Seats booked', '$seatsBooked'),
                    _infoRow(
                      context,
                      'Pay driver',
                      'R${driverPayout.toStringAsFixed(2)}',
                      highlight: true,
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 8),
            // Driver details for payout.
            FutureBuilder<List<UsersRow>>(
              future: UsersTable().querySingleRow(
                queryFn: (q) => q.eqOrNull('uid', ride.createdBy),
              ),
              builder: (context, userSnapshot) {
                final driver =
                    (userSnapshot.data != null && userSnapshot.data!.isNotEmpty)
                        ? userSnapshot.data!.first
                        : null;
                final name = [
                  driver?.firstName ?? '',
                  driver?.surname ?? '',
                ].where((s) => s.isNotEmpty).join(' ');
                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F4F8),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Driver: ${name.isNotEmpty ? name : (ride.createdBy ?? '-')}',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: null,
                              color: FlutterFlowTheme.of(context).primaryText,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      if ((driver?.paypalPayMeLink ?? '').isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            'PayPal: ${driver!.paypalPayMeLink}',
                            style:
                                FlutterFlowTheme.of(context).bodySmall.override(
                                      font: null,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                    ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(BuildContext context, String label, String value,
      {bool highlight = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: FlutterFlowTheme.of(context).bodySmall.override(
                  font: null,
                  color: FlutterFlowTheme.of(context).secondaryText,
                ),
          ),
          Text(
            value,
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  font: null,
                  color: highlight
                      ? FlutterFlowTheme.of(context).success
                      : FlutterFlowTheme.of(context).primaryText,
                  fontWeight: highlight ? FontWeight.bold : FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}
