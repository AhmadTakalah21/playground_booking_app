import 'package:playground_booking_app/global/widgets/components/categorie_common_component/categorie_common_component_model.dart';
import 'package:playground_booking_app/global/widgets/components/priary_app_bar/priary_app_bar_model.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'categories_view.dart' show CategoriesView;
import 'package:flutter/material.dart';

class CategoriesViewModel extends FlutterFlowModel<CategoriesView> {
  ///  State fields for stateful widgets in this page.

  // Model for PriaryAppBar component.
  late PriaryAppBarModel priaryAppBarModel;
  // Models for CategorieCommonComponent dynamic component.
  late FlutterFlowDynamicModels<CategorieCommonComponentModel>
      categorieCommonComponentModels;

  @override
  void initState(BuildContext context) {
    priaryAppBarModel = createModel(context, () => PriaryAppBarModel());
    categorieCommonComponentModels =
        FlutterFlowDynamicModels(() => CategorieCommonComponentModel());
  }

  @override
  void dispose() {
    priaryAppBarModel.dispose();
    categorieCommonComponentModels.dispose();
  }
}
