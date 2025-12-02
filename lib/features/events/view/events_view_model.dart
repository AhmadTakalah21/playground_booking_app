import 'package:playground_booking_app/global/widgets/components/priary_app_bar/priary_app_bar_model.dart';
import 'package:playground_booking_app/global/widgets/empty_components/no_events_component/no_events_component_model.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'events_view.dart' show EventsView;
import 'package:flutter/material.dart';

class EventsViewModel extends FlutterFlowModel<EventsView> {
  ///  State fields for stateful widgets in this component.

  // Model for PriaryAppBar component.
  late PriaryAppBarModel priaryAppBarModel;
  // Model for NoEventsComponent component.
  late NoEventsComponentModel noEventsComponentModel;

  @override
  void initState(BuildContext context) {
    priaryAppBarModel = createModel(context, () => PriaryAppBarModel());
    noEventsComponentModel =
        createModel(context, () => NoEventsComponentModel());
  }

  @override
  void dispose() {
    priaryAppBarModel.dispose();
    noEventsComponentModel.dispose();
  }
}
