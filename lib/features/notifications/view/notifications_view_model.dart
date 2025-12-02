import 'package:playground_booking_app/global/widgets/components/priary_app_bar/priary_app_bar_model.dart';
import 'package:playground_booking_app/global/widgets/empty_components/no_notifications_component/no_notifications_component_model.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'notifications_view.dart' show NotificationsView;
import 'package:flutter/material.dart';

class NotificationsViewModel extends FlutterFlowModel<NotificationsView> {
  ///  State fields for stateful widgets in this page.

  // Model for PriaryAppBar component.
  late PriaryAppBarModel priaryAppBarModel;
  // Model for NoNotificationsComponent component.
  late NoNotificationsComponentModel noNotificationsComponentModel;

  @override
  void initState(BuildContext context) {
    priaryAppBarModel = createModel(context, () => PriaryAppBarModel());
    noNotificationsComponentModel =
        createModel(context, () => NoNotificationsComponentModel());
  }

  @override
  void dispose() {
    priaryAppBarModel.dispose();
    noNotificationsComponentModel.dispose();
  }
}
