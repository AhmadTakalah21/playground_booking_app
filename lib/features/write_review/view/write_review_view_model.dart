import 'package:playground_booking_app/global/widgets/components/priary_app_bar/priary_app_bar_model.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'write_review_view.dart' show WriteReviewView;
import 'package:flutter/material.dart';

class WriteReviewViewModel extends FlutterFlowModel<WriteReviewView> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Model for PriaryAppBar component.
  late PriaryAppBarModel priaryAppBarModel;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  String? _textControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Please enter valid review.';
    }

    if (val.length < 50) {
      return 'Minimum 50 characters required in reviews';
    }
    if (val.length > 300) {
      return 'Maximum 300 characters allowed in reviews';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    priaryAppBarModel = createModel(context, () => PriaryAppBarModel());
    textControllerValidator = _textControllerValidator;
  }

  @override
  void dispose() {
    priaryAppBarModel.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
