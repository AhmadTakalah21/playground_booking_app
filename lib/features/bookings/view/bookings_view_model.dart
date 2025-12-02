import 'package:playground_booking_app/global/widgets/components/priary_app_bar/priary_app_bar_model.dart';
import 'package:playground_booking_app/global/widgets/empty_components/no_booking_component/no_booking_component_model.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'bookings_view.dart' show BookingsView;
import 'package:flutter/material.dart';

class BookingsViewModel extends FlutterFlowModel<BookingsView> {
  ///  State fields for stateful widgets in this component.

  // Model for PriaryAppBar component.
  late PriaryAppBarModel priaryAppBarModel;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Model for NoBookingComponent component.
  late NoBookingComponentModel noBookingComponentModel;

  @override
  void initState(BuildContext context) {
    priaryAppBarModel = createModel(context, () => PriaryAppBarModel());
    noBookingComponentModel =
        createModel(context, () => NoBookingComponentModel());
  }

  @override
  void dispose() {
    priaryAppBarModel.dispose();
    tabBarController?.dispose();
    noBookingComponentModel.dispose();
  }
}
