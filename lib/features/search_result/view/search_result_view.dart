import 'package:playground_booking_app/global/widgets/components/common_component/common_component_widget.dart';
import 'package:playground_booking_app/global/widgets/components/priary_app_bar/priary_app_bar_widget.dart';

import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'search_result_view_model.dart';
export 'search_result_view_model.dart';

class SearchResultView extends StatelessWidget {
  const SearchResultView({super.key});

    static String routeName = 'SearchResultPage';
  static String routePath = '/searchResultPage';

  @override
  Widget build(BuildContext context) {
    return const SearchResultPage();
  }
}

class SearchResultPage extends StatefulWidget {
  const SearchResultPage({super.key});

  @override
  State<SearchResultPage> createState() => _SearchResultPageState();
}

class _SearchResultPageState extends State<SearchResultPage>
    with TickerProviderStateMixin {
  late SearchResultViewModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SearchResultViewModel());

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
    context.watch<FFAppState>();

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
                  title: 'Search result',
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
                    final searchResultList =
                        FFAppState().searchResultList.toList();

                    return ListView.separated(
                      padding: EdgeInsets.fromLTRB(
                        0,
                        16.0,
                        0,
                        24.0,
                      ),
                      primary: false,
                      scrollDirection: Axis.vertical,
                      itemCount: searchResultList.length,
                      separatorBuilder: (_, __) => SizedBox(height: 16.0),
                      itemBuilder: (context, searchResultListIndex) {
                        final searchResultListItem =
                            searchResultList[searchResultListIndex];
                        return Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              20.0, 0.0, 20.0, 0.0),
                          child: wrapWithModel(
                            model: _model.commonComponentModels.getModel(
                              searchResultListItem.name,
                              searchResultListIndex,
                            ),
                            updateCallback: () => safeSetState(() {}),
                            child: CommonComponentWidget(
                              key: Key(
                                'Key0dk_${searchResultListItem.name}',
                              ),
                              imageHeight: 163,
                              image: searchResultListItem.image,
                              name: searchResultListItem.name,
                              address: searchResultListItem.address,
                              km: searchResultListItem.km,
                              imageList: searchResultListItem.categoriesList,
                              tapAction: () async {
                                context.pushNamed(
                                  GroundDetailsView.routeName,
                                  queryParameters: {
                                    'groundDetail': serializeParam(
                                      searchResultListItem,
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
