import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

/// The Home row of titles Reclaimerr is about to remove.
const leavingSoonRowId = 'leaving_soon';

/// A title this close to leaving is flagged as urgent.
const leavingSoonUrgentDays = 7;

/// The longest reason a deletion request carries.
const leavingSoonReasonLimit = 1000;

/// Whole days until [leavingAt], never below zero.
int leavingSoonDaysLeft(DateTime leavingAt, {DateTime? now}) =>
    max(0, leavingAt.difference(now ?? DateTime.now()).inDays);

/// What Moonbase says about one title: whether it is leaving, and what this
/// user may do about it.
@immutable
class LeavingSoonStatus {
  final bool leaving;
  final DateTime? leavingAt;
  final bool canKeep;
  final bool canRequestDelete;

  const LeavingSoonStatus({
    this.leaving = false,
    this.leavingAt,
    this.canKeep = false,
    this.canRequestDelete = false,
  });

  factory LeavingSoonStatus.fromJson(Map<String, dynamic> json) {
    final leaving = json['leaving'] == true;
    return LeavingSoonStatus(
      leaving: leaving,
      leavingAt: leaving ? parseServerDate(json['leavingAt']) : null,
      canKeep: leaving && json['canKeep'] == true,
      // Older plugins leave this out.
      canRequestDelete: json['canRequestDelete'] == true,
    );
  }
}
