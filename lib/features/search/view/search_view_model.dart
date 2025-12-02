import 'package:playground_booking_app/global/widgets/components/priary_app_bar/priary_app_bar_model.dart';
import 'package:playground_booking_app/global/widgets/empty_components/no_search_result_component/no_search_result_component_model.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'search_view.dart' show SearchView;
import 'package:flutter/material.dart';

class SearchViewModel extends FlutterFlowModel<SearchView> {
  ///  Local state fields for this page.

  List<String> result = [
    'Cricket ground',
    'Box cricket ground',
    'Garden cricket ground',
    'Large grass ground',
    'Single playing ground',
    'Boundary cricket ground',
    'Enternational cricket ground'
  ];
  void addToResult(String item) => result.add(item);
  void removeFromResult(String item) => result.remove(item);
  void removeAtIndexFromResult(int index) => result.removeAt(index);
  void insertAtIndexInResult(int index, String item) =>
      result.insert(index, item);
  void updateResultAtIndex(int index, Function(String) updateFn) =>
      result[index] = updateFn(result[index]);

  ///  State fields for stateful widgets in this page.

  // Model for PriaryAppBar component.
  late PriaryAppBarModel priaryAppBarModel;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Model for NoSearchResultComponent component.
  late NoSearchResultComponentModel noSearchResultComponentModel;

  @override
  void initState(BuildContext context) {
    priaryAppBarModel = createModel(context, () => PriaryAppBarModel());
    noSearchResultComponentModel =
        createModel(context, () => NoSearchResultComponentModel());
  }

  @override
  void dispose() {
    priaryAppBarModel.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();

    noSearchResultComponentModel.dispose();
  }
}
