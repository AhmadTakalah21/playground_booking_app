import 'package:playground_booking_app/global/widgets/components/categorie_common_component/categorie_common_component_widget.dart';
import 'package:playground_booking_app/global/widgets/components/priary_app_bar/priary_app_bar_widget.dart';

import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'categories_view_model.dart';
export 'categories_view_model.dart';

class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key});
  static String routeName = 'CategoriesPage';
  static String routePath = '/categoriesPage';

  @override
  Widget build(BuildContext context) {
    return const CategoriesPage();
  }
}

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage>
    with TickerProviderStateMixin {
  late CategoriesViewModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CategoriesViewModel());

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
                  title: 'Categories',
                  isEdit: false,
                  backAction: () async {
                    context.safePop();
                  },
                  editAction: () async {},
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
                  child: Builder(
                    builder: (context) {
                      final categorieList =
                          FFAppState().categoriesList.toList();

                      return GridView.builder(
                        padding: EdgeInsets.fromLTRB(
                          0,
                          16.0,
                          0,
                          24.0,
                        ),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          crossAxisSpacing: 16.0,
                          mainAxisSpacing: 16.0,
                          childAspectRatio: 0.6,
                        ),
                        primary: false,
                        scrollDirection: Axis.vertical,
                        itemCount: categorieList.length,
                        itemBuilder: (context, categorieListIndex) {
                          final categorieListItem =
                              categorieList[categorieListIndex];
                          return wrapWithModel(
                            model:
                                _model.categorieCommonComponentModels.getModel(
                              categorieListItem.name,
                              categorieListIndex,
                            ),
                            updateCallback: () => safeSetState(() {}),
                            child: CategorieCommonComponentWidget(
                              key: Key(
                                'Keycem_${categorieListItem.name}',
                              ),
                              image: categorieListItem.image,
                              name: categorieListItem.name,
                              color: categorieListItem.color!,
                              tapAction: () async {
                                context.pushNamed(
                                  GroundsView.routeName,
                                  queryParameters: {
                                    'name': serializeParam(
                                      categorieListItem.name,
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
