import 'package:playground_booking_app/global/widgets/components/categorie_common_component/categorie_common_component_widget.dart';
import 'package:playground_booking_app/global/widgets/components/common_component/common_component_widget.dart';
import 'package:playground_booking_app/global/widgets/components/view_all_row/view_all_row_widget.dart';

import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'home_view_model.dart';
export 'home_view_model.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return const HomePage();
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late HomeViewModel _model;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomeViewModel());

    animationsMap.addAll({
      'categorieCommonComponentOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 120.0.ms,
            duration: 600.0.ms,
            begin: 0.15,
            end: 1.0,
          ),
        ],
      ),
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(20.0, 16.0, 20.0, 16.0),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hello, ${FFAppState().userData.firstName} ${FFAppState().userData.lastName}',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            color: Color(0xFF4F4E4E),
                            fontSize: 16.0,
                            letterSpacing: 0.16,
                            fontWeight: FontWeight.normal,
                            lineHeight: 1.5,
                          ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 2.0, 0.0, 0.0),
                      child: Text(
                        'Good morning 🌞',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              fontSize: 20.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.bold,
                              lineHeight: 1.5,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
              InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  // context.pushNamed(NotificationsPageWidget.routeName);
                  context.pushNamed(NotificationsView.routeName);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondaryBackground,
                    shape: BoxShape.circle,
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(12.0),
                    child: SvgPicture.asset(
                      Theme.of(context).brightness == Brightness.dark
                          ? 'assets/images/notification_d.svg'
                          : 'assets/images/notification_l.svg',
                      width: 24.0,
                      height: 24.0,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 12.0),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () => context.pushNamed(SearchView.routeName),
                  child: Container(
                    height: 56.0,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8.0),
                            child: SvgPicture.asset(
                              'assets/images/search.svg',
                              width: 24.0,
                              height: 24.0,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Container(
                            width: 12.0,
                            decoration: BoxDecoration(),
                          ),
                          Text(
                            'Search',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryText,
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
                ),
              ),
              InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () => context.pushNamed(FilterView.routeName),
                child: Container(
                  width: 56.0,
                  height: 56.0,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).primary,
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                  child: Align(
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: SvgPicture.asset(
                      'assets/images/filter.svg',
                      width: 24.0,
                      height: 24.0,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ]
                .divide(SizedBox(width: 16.0))
                .addToStart(SizedBox(width: 20.0))
                .addToEnd(SizedBox(width: 20.0)),
          ),
        ),
        Expanded(
          child: ListView(
            padding: EdgeInsets.zero,
            primary: false,
            scrollDirection: Axis.vertical,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20.0, 10.0, 15.0, 0.0),
                child: wrapWithModel(
                  model: _model.viewAllRowModel1,
                  updateCallback: () => safeSetState(() {}),
                  child: ViewAllRowWidget(
                    title: 'Categories',
                    viewAllAction: () =>
                        context.pushNamed(CategoriesView.routeName),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
                child: Builder(
                  builder: (context) {
                    final categoriesList =
                        FFAppState().categoriesList.toList().take(4).toList();

                    return GridView.builder(
                      padding: EdgeInsets.fromLTRB(
                        0,
                        16.0,
                        0,
                        12.0,
                      ),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        crossAxisSpacing: 16.0,
                        childAspectRatio: 0.6,
                      ),
                      primary: false,
                      shrinkWrap: true,
                      scrollDirection: Axis.vertical,
                      itemCount: categoriesList.length,
                      itemBuilder: (context, categoriesListIndex) {
                        final categoriesListItem =
                            categoriesList[categoriesListIndex];
                        return wrapWithModel(
                          model: _model.categorieCommonComponentModels.getModel(
                            categoriesListItem.name,
                            categoriesListIndex,
                          ),
                          updateCallback: () => safeSetState(() {}),
                          child: CategorieCommonComponentWidget(
                            key: Key(
                              'Keyino_${categoriesListItem.name}',
                            ),
                            image: categoriesListItem.image,
                            name: categoriesListItem.name,
                            color: categoriesListItem.color!,
                            tapAction: () async {
                              context.pushNamed(
                                GroundsView.routeName,
                                queryParameters: {
                                  'name': serializeParam(
                                    categoriesListItem.name,
                                    ParamType.String,
                                  ),
                                  'dataList': serializeParam(
                                    FFAppState().categoriesOpenList,
                                    ParamType.DataStruct,
                                    isList: true,
                                  ),
                                }.withoutNulls,
                              );
                            },
                          ),
                        ).animateOnPageLoad(animationsMap[
                            'categorieCommonComponentOnPageLoadAnimation']!);
                      },
                    );
                  },
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20.0, 10.0, 15.0, 0.0),
                child: wrapWithModel(
                  model: _model.viewAllRowModel2,
                  updateCallback: () => safeSetState(() {}),
                  child: ViewAllRowWidget(
                    title: 'Popular ground',
                    viewAllAction: () async {
                      context.pushNamed(
                        GroundsView.routeName,
                        queryParameters: {
                          'name': serializeParam(
                            'Popular ground',
                            ParamType.String,
                          ),
                          'dataList': serializeParam(
                            FFAppState().popularGroundList,
                            ParamType.DataStruct,
                            isList: true,
                          ),
                        }.withoutNulls,
                      );
                    },
                  ),
                ),
              ),
              Container(
                height: 238.0,
                decoration: BoxDecoration(),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 12.0),
                  child: Builder(
                    builder: (context) {
                      final popularGroundList =
                          FFAppState().popularGroundList.toList();

                      return ListView.separated(
                        padding: EdgeInsets.fromLTRB(
                          20.0,
                          0,
                          20.0,
                          0,
                        ),
                        primary: false,
                        scrollDirection: Axis.horizontal,
                        itemCount: popularGroundList.length,
                        separatorBuilder: (_, __) => SizedBox(width: 16.0),
                        itemBuilder: (context, popularGroundListIndex) {
                          final popularGroundListItem =
                              popularGroundList[popularGroundListIndex];
                          return Container(
                            width: 260.0,
                            decoration: BoxDecoration(),
                            child: wrapWithModel(
                              model: _model.commonComponentModels1.getModel(
                                popularGroundListItem.name,
                                popularGroundListIndex,
                              ),
                              updateCallback: () => safeSetState(() {}),
                              child: CommonComponentWidget(
                                key: Key(
                                  'Key96v_${popularGroundListItem.name}',
                                ),
                                imageHeight: 126,
                                image: popularGroundListItem.image,
                                name: popularGroundListItem.name,
                                address: popularGroundListItem.address,
                                imageList: popularGroundListItem.categoriesList,
                                km: popularGroundListItem.km,
                                tapAction: () async {
                                  context.pushNamed(
                                    GroundDetailsView.routeName,
                                    queryParameters: {
                                      'groundDetail': serializeParam(
                                        popularGroundListItem,
                                        ParamType.DataStruct,
                                      ),
                                    }.withoutNulls,
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20.0, 10.0, 15.0, 0.0),
                child: wrapWithModel(
                  model: _model.viewAllRowModel3,
                  updateCallback: () => safeSetState(() {}),
                  child: ViewAllRowWidget(
                    title: 'Nearby you',
                    viewAllAction: () async {
                      context.pushNamed(
                        GroundsView.routeName,
                        queryParameters: {
                          'name': serializeParam(
                            'Nearby you',
                            ParamType.String,
                          ),
                          'dataList': serializeParam(
                            FFAppState().nearbyYouGroundList,
                            ParamType.DataStruct,
                            isList: true,
                          ),
                        }.withoutNulls,
                      );
                    },
                  ),
                ),
              ),
              Container(
                height: 266.0,
                decoration: BoxDecoration(),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 24.0),
                  child: Builder(
                    builder: (context) {
                      final nearbyYouGroundList =
                          FFAppState().nearbyYouGroundList.toList();

                      return ListView.separated(
                        padding: EdgeInsets.fromLTRB(
                          20.0,
                          0,
                          20.0,
                          0,
                        ),
                        primary: false,
                        scrollDirection: Axis.horizontal,
                        itemCount: nearbyYouGroundList.length,
                        separatorBuilder: (_, __) => SizedBox(width: 16.0),
                        itemBuilder: (context, nearbyYouGroundListIndex) {
                          final nearbyYouGroundListItem =
                              nearbyYouGroundList[nearbyYouGroundListIndex];
                          return Container(
                            width: 298.0,
                            decoration: BoxDecoration(),
                            child: wrapWithModel(
                              model: _model.commonComponentModels2.getModel(
                                nearbyYouGroundListItem.name,
                                nearbyYouGroundListIndex,
                              ),
                              updateCallback: () => safeSetState(() {}),
                              child: CommonComponentWidget(
                                key: Key(
                                  'Keyd3g_${nearbyYouGroundListItem.name}',
                                ),
                                imageHeight: 150,
                                image: nearbyYouGroundListItem.image,
                                name: nearbyYouGroundListItem.name,
                                address: nearbyYouGroundListItem.address,
                                imageList:
                                    nearbyYouGroundListItem.categoriesList,
                                km: nearbyYouGroundListItem.km,
                                tapAction: () async {
                                  context.pushNamed(
                                    GroundDetailsView.routeName,
                                    queryParameters: {
                                      'groundDetail': serializeParam(
                                        nearbyYouGroundListItem,
                                        ParamType.DataStruct,
                                      ),
                                    }.withoutNulls,
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
