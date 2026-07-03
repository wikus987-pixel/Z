import '/backend/supabase/supabase.dart';
import '/components/ride_item_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'edit_profile_page_model.dart';
export 'edit_profile_page_model.dart';

class EditProfilePageWidget extends StatefulWidget {
  const EditProfilePageWidget({super.key, this.userID});
  final String? userID;
  static String routeName = 'EditProfilePage';
  static String routePath = 'editProfilePage';
  @override
  State<EditProfilePageWidget> createState() => _EditProfilePageWidgetState();
}

class _EditProfilePageWidgetState extends State<EditProfilePageWidget> {
  late EditProfilePageModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EditProfilePageModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final targetUid = widget.userID ?? '';
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                decoration: BoxDecoration(color: FlutterFlowTheme.of(context).secondaryBackground),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Row(
                    children: [
                      FlutterFlowIconButton(
                        borderRadius: 8.0, buttonSize: 40.0, fillColor: Colors.transparent,
                        icon: Icon(Icons.arrow_back_rounded, color: FlutterFlowTheme.of(context).primaryText, size: 24.0),
                        onPressed: () => context.safePop(),
                      ),
                      const SizedBox(width: 16.0),
                      Text('Edit Profile', style: FlutterFlowTheme.of(context).titleLarge.override(font: GoogleFonts.interTight(fontWeight: FontWeight.bold))),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: FutureBuilder<List<UsersRow>>(
                  future: UsersTable().queryRows(queryFn: (q) => q.eq('uid', targetUid).limit(1)),
                  builder: (context, userSnapshot) {
                    if (!userSnapshot.hasData) return const Center(child: CircularProgressIndicator());
                    final userRows = userSnapshot.data!;
                    final userProfile = userRows.isNotEmpty ? userRows.first : null;
                    return SingleChildScrollView(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Center(
                            child: Column(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(50.0),
                                  child: CachedNetworkImage(imageUrl: 'https://dreamflow.cloud', width: 100.0, height: 100.0, fit: BoxFit.cover),
                                ),
                                const SizedBox(height: 12.0),
                                Text('Change Photo', style: TextStyle(color: FlutterFlowTheme.of(context).primary)),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24.0),
                          Text('Personal Information: ${userProfile?.firstName ?? ""} ${userProfile?.surname ?? ""}', style: FlutterFlowTheme.of(context).titleMedium.override(font: GoogleFonts.interTight(fontWeight: FontWeight.bold))),
                          const SizedBox(height: 24.0),
                          Text('Your Open Rides', style: FlutterFlowTheme.of(context).titleMedium.override(font: GoogleFonts.interTight(fontWeight: FontWeight.bold))),
                          const SizedBox(height: 12.0),
                          FutureBuilder<List<RidesRow>>(
                            future: RidesTable().queryRows(queryFn: (q) => q.eq('user_id', targetUid).eq('status', 'Available')),
                            builder: (context, ridesSnapshot) {
                              if (!ridesSnapshot.hasData) return const Center(child: CircularProgressIndicator());
                              final openRides = ridesSnapshot.data!;
                              if (openRides.isEmpty) return const Padding(padding: EdgeInsets.only(top: 16.0), child: Text('No open rides found.', textAlign: TextAlign.center));
                              return ListView.builder(
                                shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
                                itemCount: openRides.length,
                                itemBuilder: (context, index) {
                                  final rideItem = openRides[index];
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                                    child: RideItemWidget(
                                      destination: rideItem.arrivalLocation ?? 'Unknown',
                                      departuretime: rideItem.departureTime,
                                      statusColor: FlutterFlowTheme.of(context).success,
                                      status: rideItem.rideStatus ?? 'Active',
                                      departure: rideItem.departureLocation ?? 'Unknown',
                                      numberofseatsavailable: (rideItem.seatsAvailable ?? 0).toString(),
                                      priceperseat: (rideItem.pricePerSeat ?? 0.0).toStringAsFixed(2),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    );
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