import 'package:playground_booking_app/global/widgets/components/priary_app_bar/priary_app_bar_model.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'ground_category_view.dart' show GroundCategoryView;
import 'package:flutter/material.dart';

class GroundCategoryViewModel
    extends FlutterFlowModel<GroundCategoryView> {
  ///  Local state fields for this page.

  String? select;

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
