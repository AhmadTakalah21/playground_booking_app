import 'package:playground_booking_app/global/widgets/components/categorie_common_component/categorie_common_component_model.dart';
import 'package:playground_booking_app/global/widgets/components/priary_app_bar/priary_app_bar_model.dart';
import 'package:playground_booking_app/global/widgets/components/view_all_row/view_all_row_model.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'filter_view.dart' show FilterView;
import 'package:flutter/material.dart';

class FilterViewModel extends FlutterFlowModel<FilterView> {
  ///  Local state fields for this page.

  List<String> priceRangeList = [
    '\$20.00 To \$50.00 ',
    '\$50.00 To \$100.00 ',
    '\$100.00 To \$150.00 ',
    '\$150.00 To \$200.00 ',
    '\$200.00 To \$250.00 ',
    '\$250.00 To \$300.00 '
  ];
  void addToPriceRangeList(String item) => priceRangeList.add(item);
  void removeFromPriceRangeList(String item) => priceRangeList.remove(item);
  void removeAtIndexFromPriceRangeList(int index) =>
      priceRangeList.removeAt(index);
  void insertAtIndexInPriceRangeList(int index, String item) =>
      priceRangeList.insert(index, item);
  void updatePriceRangeListAtIndex(int index, Function(String) updateFn) =>
      priceRangeList[index] = updateFn(priceRangeList[index]);

  String? select;

  int? radio;

  String? selectedCategorie;

  bool isTap = false;

  ///  State fields for stateful widgets in this page.

  // Model for PriaryAppBar component.
  late PriaryAppBarModel priaryAppBarModel;
  // Model for ViewAllRow component.
  late ViewAllRowModel viewAllRowModel;
  // Models for CategorieCommonComponent dynamic component.
  late FlutterFlowDynamicModels<CategorieCommonComponentModel>
      categorieCommonComponentModels;

  @override
  void initState(BuildContext context) {
    priaryAppBarModel = createModel(context, () => PriaryAppBarModel());
    viewAllRowModel = createModel(context, () => ViewAllRowModel());
    categorieCommonComponentModels =
        FlutterFlowDynamicModels(() => CategorieCommonComponentModel());
  }

  @override
  void dispose() {
    priaryAppBarModel.dispose();
    viewAllRowModel.dispose();
    categorieCommonComponentModels.dispose();
  }
}
