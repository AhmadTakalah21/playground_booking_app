import 'package:playground_booking_app/global/widgets/components/categorie_common_component/categorie_common_component_model.dart';
import 'package:playground_booking_app/global/widgets/components/common_component/common_component_model.dart';
import 'package:playground_booking_app/global/widgets/components/view_all_row/view_all_row_model.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'home_view.dart' show HomeView;
import 'package:flutter/material.dart';

class HomeViewModel extends FlutterFlowModel<HomeView> {
  ///  State fields for stateful widgets in this component.

  // Model for ViewAllRow component.
  late ViewAllRowModel viewAllRowModel1;
  // Models for CategorieCommonComponent dynamic component.
  late FlutterFlowDynamicModels<CategorieCommonComponentModel>
      categorieCommonComponentModels;
  // Model for ViewAllRow component.
  late ViewAllRowModel viewAllRowModel2;
  // Models for CommonComponent dynamic component.
  late FlutterFlowDynamicModels<CommonComponentModel> commonComponentModels1;
  // Model for ViewAllRow component.
  late ViewAllRowModel viewAllRowModel3;
  // Models for CommonComponent dynamic component.
  late FlutterFlowDynamicModels<CommonComponentModel> commonComponentModels2;

  @override
  void initState(BuildContext context) {
    viewAllRowModel1 = createModel(context, () => ViewAllRowModel());
    categorieCommonComponentModels =
        FlutterFlowDynamicModels(() => CategorieCommonComponentModel());
    viewAllRowModel2 = createModel(context, () => ViewAllRowModel());
    commonComponentModels1 =
        FlutterFlowDynamicModels(() => CommonComponentModel());
    viewAllRowModel3 = createModel(context, () => ViewAllRowModel());
    commonComponentModels2 =
        FlutterFlowDynamicModels(() => CommonComponentModel());
  }

  @override
  void dispose() {
    viewAllRowModel1.dispose();
    categorieCommonComponentModels.dispose();
    viewAllRowModel2.dispose();
    commonComponentModels1.dispose();
    viewAllRowModel3.dispose();
    commonComponentModels2.dispose();
  }
}
