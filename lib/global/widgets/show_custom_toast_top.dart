// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:fluttertoast/fluttertoast.dart';

Future showCustomToastTop(BuildContext context, String text) async {
  // Add your function code here!
  Fluttertoast.showToast(
    msg: text,
    toastLength: Toast.LENGTH_SHORT,
    gravity: ToastGravity.TOP,
    timeInSecForIosWeb: 1,
    backgroundColor: FlutterFlowTheme.of(context).primaryText,
    textColor: FlutterFlowTheme.of(context).toastText,
    fontSize: 16,
  );
}
