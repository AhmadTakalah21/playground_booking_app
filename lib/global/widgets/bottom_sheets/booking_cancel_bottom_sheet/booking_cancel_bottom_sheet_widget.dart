import 'package:playground_booking_app/global/widgets/dialog_boxs/booking_cancel_dialog/booking_cancel_dialog_widget.dart';
import 'package:playground_booking_app/global/widgets/show_custom_toast_top.dart' as actions;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'booking_cancel_bottom_sheet_model.dart';
export 'booking_cancel_bottom_sheet_model.dart';

class BookingCancelBottomSheetWidget extends StatefulWidget {
  const BookingCancelBottomSheetWidget({super.key});

  @override
  State<BookingCancelBottomSheetWidget> createState() =>
      _BookingCancelBottomSheetWidgetState();
}

class _BookingCancelBottomSheetWidgetState
    extends State<BookingCancelBottomSheetWidget> {
  late BookingCancelBottomSheetModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BookingCancelBottomSheetModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 1.0),
      child: Container(
        width: double.infinity,
        height: MediaQuery.sizeOf(context).height * 0.5,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).primaryBackground,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(0.0),
            bottomRight: Radius.circular(0.0),
            topLeft: Radius.circular(16.0),
            topRight: Radius.circular(16.0),
          ),
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(20.0, 35.0, 20.0, 0.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 4.0),
                child: Text(
                  'Reason to cancel?',
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'SF Pro Display',
                        fontSize: 20.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.bold,
                        lineHeight: 1.5,
                      ),
                ),
              ),
              Expanded(
                child: Builder(
                  builder: (context) {
                    final reasonsList = _model.reasonList.toList();

                    return ListView.builder(
                      padding: EdgeInsets.fromLTRB(
                        0,
                        0,
                        0,
                        16.0,
                      ),
                      primary: false,
                      scrollDirection: Axis.vertical,
                      itemCount: reasonsList.length,
                      itemBuilder: (context, reasonsListIndex) {
                        final reasonsListItem = reasonsList[reasonsListIndex];
                        return InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            _model.select = reasonsListIndex;
                            safeSetState(() {});
                          },
                          child: Container(
                            decoration: BoxDecoration(),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 12.0, 0.0, 12.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Builder(
                                    builder: (context) {
                                      if (reasonsListIndex == _model.select) {
                                        return SvgPicture.asset(
                                          'assets/images/radio_button_f.svg',
                                          width: 24.0,
                                          height: 24.0,
                                          fit: BoxFit.cover,
                                        );
                                      } else {
                                        return SvgPicture.asset(
                                          'assets/images/radio_button_u.svg',
                                          width: 24.0,
                                          height: 24.0,
                                          fit: BoxFit.cover,
                                        );
                                      }
                                    },
                                  ),
                                  Container(
                                    width: 16.0,
                                    decoration: BoxDecoration(),
                                  ),
                                  Text(
                                    reasonsListItem,
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'SF Pro Display',
                                          fontSize: 16.0,
                                          letterSpacing: 0.16,
                                          fontWeight: FontWeight.normal,
                                          lineHeight: 1.5,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 32.0),
                child: FFButtonWidget(
                  onPressed: () async {
                    if (_model.select != null) {
                      await showModalBottomSheet(
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        enableDrag: false,
                        context: context,
                        builder: (context) {
                          return Padding(
                            padding: MediaQuery.viewInsetsOf(context),
                            child: BookingCancelDialogWidget(
                              tapAction: () async {
                                context.goNamed(DashboardView.routeName);
                                //context.goNamed(HomePageWidget.routeName);
                              },
                            ),
                          );
                        },
                      ).then((value) => safeSetState(() {}));
                    } else {
                      await actions.showCustomToastTop(
                        context,
                        'Please select any one reason',
                      );
                    }
                  },
                  text: 'Cancel booking',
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
                  showLoadingIndicator: false,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
