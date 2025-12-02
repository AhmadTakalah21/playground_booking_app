import 'package:playground_booking_app/global/widgets/components/priary_app_bar/priary_app_bar_model.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'grounds_view.dart' show MyGroundsView;
import 'package:flutter/material.dart';

class MyGroundsViewModel extends FlutterFlowModel<MyGroundsView> {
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
