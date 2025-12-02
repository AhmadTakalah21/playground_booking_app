import 'package:playground_booking_app/features/bookings/view/bookings_view_model.dart';
import 'package:playground_booking_app/features/events/view/events_view_model.dart';
import 'package:playground_booking_app/features/history/view/history_view_model.dart';
import 'package:playground_booking_app/features/home/view/home_view_model.dart';
import 'package:playground_booking_app/features/profile/view/profile/profile_view_model.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'dashboard_view.dart' show DashboardView;
import 'package:flutter/material.dart';

class DashboardViewModel extends FlutterFlowModel<DashboardView> {

  late HomeViewModel homeViewModel;
  late BookingsViewModel bookingsViewModel;
  late EventsViewModel eventsViewModel;
  late HistoryViewModel historyViewModel;
  late ProfileViewModel profileViewModel;

  @override
  void initState(BuildContext context) {
    homeViewModel = createModel(context, () => HomeViewModel());
    bookingsViewModel = createModel(context, () => BookingsViewModel());
    eventsViewModel = createModel(context, () => EventsViewModel());
    historyViewModel = createModel(context, () => HistoryViewModel());
    profileViewModel = createModel(context, () => ProfileViewModel());
  }

  @override
  void dispose() {
    homeViewModel.dispose();
    bookingsViewModel.dispose();
    eventsViewModel.dispose();
    historyViewModel.dispose();
    profileViewModel.dispose();
  }
}
