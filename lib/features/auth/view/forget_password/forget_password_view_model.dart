import 'package:playground_booking_app/global/widgets/components/priary_app_bar/priary_app_bar_model.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'forget_password_view.dart' show ForgetPasswordView;
import 'package:flutter/material.dart';

class ForgetPasswordViewModel
    extends FlutterFlowModel<ForgetPasswordView> {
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
      return 'Please enter email address.';
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return 'Please enter valid email address.';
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
