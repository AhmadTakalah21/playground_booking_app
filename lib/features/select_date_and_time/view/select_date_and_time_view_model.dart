import 'package:playground_booking_app/global/widgets/components/priary_app_bar/priary_app_bar_model.dart';

import '/flutter_flow/flutter_flow_calendar.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'select_date_and_time_view.dart' show SelectDateAndTimeView;
import 'package:flutter/material.dart';

class SelectDateAndTimeViewModel
    extends FlutterFlowModel<SelectDateAndTimeView> {
  ///  Local state fields for this page.

  List<String> timeList = [
    '10:00 PM to 12:00 PM',
    '12:00 PM to 02:00 PM',
    '02:00 PM to 04:00 PM',
    '04:00 PM to 06:00 PM',
    '06:00 PM to 08:00 PM',
    '08:00 PM to 10:00 PM'
  ];
  void addToTimeList(String item) => timeList.add(item);
  void removeFromTimeList(String item) => timeList.remove(item);
  void removeAtIndexFromTimeList(int index) => timeList.removeAt(index);
  void insertAtIndexInTimeList(int index, String item) =>
      timeList.insert(index, item);
  void updateTimeListAtIndex(int index, Function(String) updateFn) =>
      timeList[index] = updateFn(timeList[index]);

  String? select;

  DateTime? date;

  ///  State fields for stateful widgets in this page.

  // Model for PriaryAppBar component.
  late PriaryAppBarModel priaryAppBarModel;
  // State field(s) for Calendar widget.
  DateTimeRange? calendarSelectedDay;

  @override
  void initState(BuildContext context) {
    priaryAppBarModel = createModel(context, () => PriaryAppBarModel());
    calendarSelectedDay = DateTimeRange(
      start: DateTime.now().startOfDay,
      end: DateTime.now().endOfDay,
    );
  }

  @override
  void dispose() {
    priaryAppBarModel.dispose();
  }
}
