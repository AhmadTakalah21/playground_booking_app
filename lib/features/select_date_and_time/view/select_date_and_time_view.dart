import 'package:playground_booking_app/global/widgets/components/priary_app_bar/priary_app_bar_widget.dart';
import 'package:playground_booking_app/global/widgets/show_custom_toast_top.dart' as actions;

import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_calendar.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'select_date_and_time_view_model.dart';
export 'select_date_and_time_view_model.dart';

class SelectDateAndTimeView extends StatelessWidget {
  const SelectDateAndTimeView({super.key, required this.detail});
  final GroundModelStruct? detail;

  static String routeName = 'SelectDateAndTimePage';
  static String routePath = '/selectDateAndTimePage';

  @override
  Widget build(BuildContext context) {
    return SelectDateAndTimePage(detail: detail);
  }
}

class SelectDateAndTimePage extends StatefulWidget {
  const SelectDateAndTimePage({
    super.key,
    required this.detail,
  });
  final GroundModelStruct? detail;

  @override
  State<SelectDateAndTimePage> createState() => _SelectDateAndTimePageState();
}

class _SelectDateAndTimePageState extends State<SelectDateAndTimePage> {
  late SelectDateAndTimeViewModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SelectDateAndTimeViewModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              wrapWithModel(
                model: _model.priaryAppBarModel,
                updateCallback: () => safeSetState(() {}),
                child: PriaryAppBarWidget(
                  isBack: true,
                  title: 'Select date & time',
                  isEdit: false,
                  backAction: () async {
                    context.safePop();
                  },
                  editAction: () async {},
                ),
              ),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.fromLTRB(
                    0,
                    16.0,
                    0,
                    16.0,
                  ),
                  primary: false,
                  scrollDirection: Axis.vertical,
                  children: [
                    FlutterFlowCalendar(
                      color: FlutterFlowTheme.of(context).primary,
                      iconColor: FlutterFlowTheme.of(context).primaryText,
                      weekFormat: false,
                      weekStartsMonday: true,
                      initialDate: getCurrentTimestamp,
                      rowHeight: 61.0,
                      onChange: (DateTimeRange? newSelectedDate) async {
                        if (_model.calendarSelectedDay == newSelectedDate) {
                          return;
                        }
                        _model.calendarSelectedDay = newSelectedDate;
                        _model.date = _model.calendarSelectedDay?.start;
                        safeSetState(() {});
                        safeSetState(() {});
                      },
                      titleStyle:
                          FlutterFlowTheme.of(context).titleLarge.override(
                                fontFamily: 'SF Pro Display',
                                fontSize: 20.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.bold,
                              ),
                      dayOfWeekStyle:
                          FlutterFlowTheme.of(context).bodyLarge.override(
                                fontFamily: 'SF Pro Display',
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w600,
                              ),
                      dateStyle: FlutterFlowTheme.of(context)
                          .bodyMedium
                          .override(
                            fontFamily: 'SF Pro Display',
                            color: FlutterFlowTheme.of(context).secondaryText,
                            fontSize: 18.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w600,
                          ),
                      selectedDateStyle:
                          FlutterFlowTheme.of(context).titleSmall.override(
                                fontFamily: 'SF Pro Display',
                                color: FlutterFlowTheme.of(context).white,
                                fontSize: 18.0,
                                letterSpacing: 0.0,
                              ),
                      inactiveDateStyle:
                          FlutterFlowTheme.of(context).labelMedium.override(
                                fontFamily: 'SF Pro Display',
                                color: Colors.transparent,
                                fontSize: 18.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w600,
                              ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          20.0, 16.0, 20.0, 16.0),
                      child: Text(
                        'Select time',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              fontSize: 20.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.bold,
                              lineHeight: 1.5,
                            ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
                      child: Builder(
                        builder: (context) {
                          final timeItemsList = _model.timeList.toList();

                          return GridView.builder(
                            padding: EdgeInsets.zero,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 16.0,
                              mainAxisSpacing: 16.0,
                              childAspectRatio: 3.0,
                            ),
                            primary: false,
                            shrinkWrap: true,
                            scrollDirection: Axis.vertical,
                            itemCount: timeItemsList.length,
                            itemBuilder: (context, timeItemsListIndex) {
                              final timeItemsListItem =
                                  timeItemsList[timeItemsListIndex];
                              return InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  _model.select = timeItemsListItem;
                                  safeSetState(() {});
                                },
                                child: Container(
                                  width: double.infinity,
                                  height: double.infinity,
                                  decoration: BoxDecoration(
                                    color: _model.select == timeItemsListItem
                                        ? (Theme.of(context).brightness ==
                                                Brightness.dark
                                            ? Color(0x320E795D)
                                            : FlutterFlowTheme.of(context)
                                                .secondary)
                                        : FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                    borderRadius: BorderRadius.circular(16.0),
                                    border: Border.all(
                                      color: _model.select == timeItemsListItem
                                          ? FlutterFlowTheme.of(context).primary
                                          : Colors.transparent,
                                      width: 1.0,
                                    ),
                                  ),
                                  child: Align(
                                    alignment: AlignmentDirectional(-1.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          16.0, 0.0, 16.0, 0.0),
                                      child: Text(
                                        timeItemsListItem,
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SF Pro Display',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              fontSize: 16.0,
                                              letterSpacing: 0.16,
                                              fontWeight: FontWeight.normal,
                                              lineHeight: 1.5,
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20.0, 16.0, 20.0, 32.0),
                child: FFButtonWidget(
                  onPressed: () async {
                    if (_model.select != null && _model.select != '') {
                      context.pushNamed(
                        BookingDetailsView.routeName,
                        queryParameters: {
                          'detail': serializeParam(
                            widget.detail,
                            ParamType.DataStruct,
                          ),
                          'date': serializeParam(
                            _model.date,
                            ParamType.DateTime,
                          ),
                          'time': serializeParam(
                            _model.select,
                            ParamType.String,
                          ),
                        }.withoutNulls,
                      );
                    } else {
                      await actions.showCustomToastTop(
                        context,
                        'Please select time',
                      );
                    }
                  },
                  text: 'Continue',
                  options: FFButtonOptions(
                    width: double.infinity,
                    height: 56.0,
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    iconPadding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    color: FlutterFlowTheme.of(context).primary,
                    textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                          fontFamily: 'SF Pro Display',
                          color: Colors.white,
                          fontSize: 18.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.bold,
                        ),
                    elevation: 0.0,
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
