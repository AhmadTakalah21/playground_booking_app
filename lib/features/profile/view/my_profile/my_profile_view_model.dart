import 'package:playground_booking_app/global/widgets/components/priary_app_bar/priary_app_bar_model.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'my_profile_view.dart' show MyProfileView;
import 'package:flutter/material.dart';

class MyProfileViewModel extends FlutterFlowModel<MyProfileView> {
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
