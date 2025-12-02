import 'package:playground_booking_app/global/widgets/components/common_component/common_component_model.dart';
import 'package:playground_booking_app/global/widgets/components/priary_app_bar/priary_app_bar_model.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'grounds_view.dart' show GroundsView;
import 'package:flutter/material.dart';

class GroundsViewModel extends FlutterFlowModel<GroundsView> {
  ///  State fields for stateful widgets in this page.

  // Model for PriaryAppBar component.
  late PriaryAppBarModel priaryAppBarModel;
  // Models for CommonComponent dynamic component.
  late FlutterFlowDynamicModels<CommonComponentModel> commonComponentModels;

  @override
  void initState(BuildContext context) {
    priaryAppBarModel = createModel(context, () => PriaryAppBarModel());
    commonComponentModels =
        FlutterFlowDynamicModels(() => CommonComponentModel());
  }

  @override
  void dispose() {
    priaryAppBarModel.dispose();
    commonComponentModels.dispose();
  }
}
