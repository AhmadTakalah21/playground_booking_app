import 'package:playground_booking_app/global/widgets/components/view_all_row/view_all_row_model.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'ground_details_view.dart' show GroundDetailsView;
import 'package:flutter/material.dart';

class GroundDetailsViewModel extends FlutterFlowModel<GroundDetailsView> {
  ///  Local state fields for this page.

  int? selectGround;

  ///  State fields for stateful widgets in this page.

  // Model for ViewAllRow component.
  late ViewAllRowModel viewAllRowModel;

  @override
  void initState(BuildContext context) {
    viewAllRowModel = createModel(context, () => ViewAllRowModel());
  }

  @override
  void dispose() {
    viewAllRowModel.dispose();
  }
}
