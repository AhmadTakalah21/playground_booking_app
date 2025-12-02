import 'package:playground_booking_app/global/widgets/components/common_component/common_component_widget.dart';
import 'package:playground_booking_app/global/widgets/components/priary_app_bar/priary_app_bar_widget.dart';

import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'grounds_view_model.dart';
export 'grounds_view_model.dart';

class GroundsView extends StatelessWidget {
  const GroundsView({
    super.key,
    required this.name,
    required this.dataList,
  });
  final String? name;
  final List<GroundModelStruct>? dataList;

  static String routeName = 'ViewAllPage';
  static String routePath = '/viewAllPage';

  @override
  Widget build(BuildContext context) {
    return GroundsPage(name: name, dataList: dataList);
  }
}

class GroundsPage extends StatefulWidget {
  const GroundsPage({
    super.key,
    required this.name,
    required this.dataList,
  });

  final String? name;
  final List<GroundModelStruct>? dataList;

  @override
  State<GroundsPage> createState() => _GroundsPageState();
}

class _GroundsPageState extends State<GroundsPage>
    with TickerProviderStateMixin {
  late GroundsViewModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => GroundsViewModel());

    animationsMap.addAll({
      'commonComponentOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 200.0.ms,
            duration: 400.0.ms,
            begin: Offset(0.0, 100.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
    });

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
        key: scaffoldKey,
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
                  title: widget.name!,
                  isEdit: false,
                  backAction: () async {
                    context.safePop();
                  },
                  editAction: () async {},
                ),
              ),
              Expanded(
                child: Builder(
                  builder: (context) {
                    final dataList = widget.dataList!.toList();

                    return ListView.separated(
                      padding: EdgeInsets.fromLTRB(
                        0,
                        16.0,
                        0,
                        24.0,
                      ),
                      primary: false,
                      scrollDirection: Axis.vertical,
                      itemCount: dataList.length,
                      separatorBuilder: (_, __) => SizedBox(height: 16.0),
                      itemBuilder: (context, dataListIndex) {
                        final dataListItem = dataList[dataListIndex];
                        return Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              20.0, 0.0, 20.0, 0.0),
                          child: wrapWithModel(
                            model: _model.commonComponentModels.getModel(
                              dataListItem.name,
                              dataListIndex,
                            ),
                            updateCallback: () => safeSetState(() {}),
                            child: CommonComponentWidget(
                              key: Key(
                                'Key02q_${dataListItem.name}',
                              ),
                              imageHeight: 163,
                              image: dataListItem.image,
                              name: dataListItem.name,
                              address: dataListItem.address,
                              km: dataListItem.km,
                              imageList: dataListItem.categoriesList,
                              tapAction: () async {
                                context.pushNamed(
                                  GroundDetailsView.routeName,
                                  queryParameters: {
                                    'groundDetail': serializeParam(
                                      dataListItem,
                                      ParamType.DataStruct,
                                    ),
                                  }.withoutNulls,
                                );
                              },
                            ),
                          ).animateOnPageLoad(animationsMap[
                              'commonComponentOnPageLoadAnimation']!),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
