import 'package:playground_booking_app/global/widgets/components/priary_app_bar/priary_app_bar_model.dart';
import 'package:playground_booking_app/global/widgets/empty_components/no_history_component/no_history_component_model.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'history_view.dart' show HistoryView;
import 'package:flutter/material.dart';

class HistoryViewModel extends FlutterFlowModel<HistoryView> {
  ///  State fields for stateful widgets in this component.

  // Model for PriaryAppBar component.
  late PriaryAppBarModel priaryAppBarModel;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Model for NoHistoryComponent component.
  late NoHistoryComponentModel noHistoryComponentModel;

  @override
  void initState(BuildContext context) {
    priaryAppBarModel = createModel(context, () => PriaryAppBarModel());
    noHistoryComponentModel =
        createModel(context, () => NoHistoryComponentModel());
  }

  @override
  void dispose() {
    priaryAppBarModel.dispose();
    tabBarController?.dispose();
    noHistoryComponentModel.dispose();
  }
}
