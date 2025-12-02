import '/flutter_flow/flutter_flow_util.dart';
import 'booking_cancel_bottom_sheet_widget.dart'
    show BookingCancelBottomSheetWidget;
import 'package:flutter/material.dart';

class BookingCancelBottomSheetModel
    extends FlutterFlowModel<BookingCancelBottomSheetWidget> {
  ///  Local state fields for this component.

  List<String> reasonList = [
    'I don’t have enough teammates.',
    'I don’t like the venue.',
    'I am shifting to a new venue.',
    'Wrong venue.',
    'I have changed my mind.',
    'Other'
  ];
  void addToReasonList(String item) => reasonList.add(item);
  void removeFromReasonList(String item) => reasonList.remove(item);
  void removeAtIndexFromReasonList(int index) => reasonList.removeAt(index);
  void insertAtIndexInReasonList(int index, String item) =>
      reasonList.insert(index, item);
  void updateReasonListAtIndex(int index, Function(String) updateFn) =>
      reasonList[index] = updateFn(reasonList[index]);

  int? select;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
