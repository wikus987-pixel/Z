import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '/flutter_flow/custom_functions.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/uploaded_file.dart';
import '/backend/backend.dart';
import '/backend/supabase/supabase.dart';
import '/auth/supabase_auth/auth_util.dart';

/// Returns a consistent colour for a ride status used across all screens.
Color rideStatusColor(String? status) {
  switch ((status ?? '').toLowerCase()) {
    case 'open':
      return const Color(0xFF249689); // success green
    case 'pending':
      return const Color(0xFFF9CF58); // warning amber
    case 'booked':
      return const Color(0xFF4B39EF); // primary blue
    case 'fully booked':
    case 'fullybooked':
      return const Color(0xFF57636C); // grey
    case 'completed':
    case 'closed':
      return const Color(0xFFFF5963); // error red
    default:
      return const Color(0xFF249689);
  }
}
