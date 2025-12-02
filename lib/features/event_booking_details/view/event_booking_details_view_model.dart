import 'package:playground_booking_app/global/widgets/components/priary_app_bar/priary_app_bar_model.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'event_booking_details_view.dart' show EventBookingDetailsView;
import 'package:flutter/material.dart';

class EventBookingDetailsViewModel
    extends FlutterFlowModel<EventBookingDetailsView> {
  ///  Local state fields for this page.

  int? select;

  ///  State fields for stateful widgets in this page.

  // Model for PriaryAppBar component.
  late PriaryAppBarModel priaryAppBarModel;

  @override
  void initState(BuildContext context) {
    priaryAppBarModel = createModel(context, () => PriaryAppBarModel());
  }

  @override
  void dispose() {
    priaryAppBarModel.dispose();
  }
}
