import 'package:playground_booking_app/global/widgets/components/common_component/common_component_model.dart';
import 'package:playground_booking_app/global/widgets/components/priary_app_bar/priary_app_bar_model.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'search_result_view.dart' show SearchResultView;
import 'package:flutter/material.dart';

class SearchResultViewModel extends FlutterFlowModel<SearchResultView> {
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
