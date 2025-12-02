import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '/backend/schema/structs/index.dart';

import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  bool showSplashImage = true;

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      // errorBuilder: (context, state) => SplashPageWidget(),
      errorBuilder: (context, state) => SplashView(),
      routes: [
        // FFRoute(
        //   name: '_initialize',
        //   path: '/',
        //   builder: (context, _) => SplashPageWidget(),
        // ),
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => SplashView(),
        ),
        // FFRoute(
        //   name: HomePageWidget.routeName,
        //   path: HomePageWidget.routePath,
        //   builder: (context, params) => HomePageWidget(),
        // ),
        FFRoute(
          name: DashboardView.routeName,
          path: DashboardView.routePath,
          builder: (context, params) => DashboardView(),
        ),
        
        // FFRoute(
        //   name: SplashPageWidget.routeName,
        //   path: SplashPageWidget.routePath,
        //   builder: (context, params) => SplashPageWidget(),
        // ),
        FFRoute(
          name: SplashView.routeName,
          path: SplashView.routePath,
          builder: (context, params) => SplashView(),
        ),
       
        // FFRoute(
        //   name: OnboardingPageWidget.routeName,
        //   path: OnboardingPageWidget.routePath,
        //   builder: (context, params) => OnboardingPageWidget(),
        // ),
         FFRoute(
          name: OnboardingView.routeName,
          path: OnboardingView.routePath,
          builder: (context, params) => OnboardingView(),
        ),
        // FFRoute(
        //   name: ImagePageWidget.routeName,
        //   path: ImagePageWidget.routePath,
        //   builder: (context, params) => ImagePageWidget(),
        // ),

        // FFRoute(
        //   name: LogInPageWidget.routeName,
        //   path: LogInPageWidget.routePath,
        //   builder: (context, params) => LogInPageWidget(
        //     isInner: params.getParam(
        //       'isInner',
        //       ParamType.bool,
        //     ),
        //   ),
        // ),
        FFRoute(
          name: SignInView.routeName,
          path: SignInView.routePath,
          builder: (context, params) => SignInView(
            isInner: params.getParam(
              'isInner',
              ParamType.bool,
            ),
          ),
        ),
        // FFRoute(
        //   name: SignUpPageWidget.routeName,
        //   path: SignUpPageWidget.routePath,
        //   builder: (context, params) => SignUpPageWidget(
        //     isInner: params.getParam(
        //       'isInner',
        //       ParamType.bool,
        //     ),
        //     isHome: params.getParam(
        //       'isHome',
        //       ParamType.bool,
        //     ),
        //   ),
        // ),
        FFRoute(
          name: SignUpView.routeName,
          path: SignUpView.routePath,
          builder: (context, params) => SignUpView(
            isInner: params.getParam(
              'isInner',
              ParamType.bool,
            ),
            isHome: params.getParam(
              'isHome',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: ForgetPasswordView.routeName,
          path: ForgetPasswordView.routePath,
          builder: (context, params) => ForgetPasswordView(),
        ),
        // FFRoute(
        //   name: VerificationPageWidget.routeName,
        //   path: VerificationPageWidget.routePath,
        //   builder: (context, params) => VerificationPageWidget(
        //     email: params.getParam(
        //       'email',
        //       ParamType.String,
        //     ),
        //   ),
        // ),
        FFRoute(
          name: VerifyView.routeName,
          path: VerifyView.routePath,
          builder: (context, params) => VerifyView(
            email: params.getParam(
              'email',
              ParamType.String,
            ),
          ),
        ),
        // FFRoute(
        //   name: ResetPasswordPageWidget.routeName,
        //   path: ResetPasswordPageWidget.routePath,
        //   builder: (context, params) => ResetPasswordPageWidget(),
        // ),
        FFRoute(
          name: ResetPasswordView.routeName,
          path: ResetPasswordView.routePath,
          builder: (context, params) => ResetPasswordView(),
        ),
        // FFRoute(
        //   name: MyProfilePageWidget.routeName,
        //   path: MyProfilePageWidget.routePath,
        //   builder: (context, params) => MyProfilePageWidget(),
        // ),
        FFRoute(
          name: MyProfileView.routeName,
          path: MyProfileView.routePath,
          builder: (context, params) => MyProfileView(),
        ),
        // FFRoute(
        //   name: EditProfilePageWidget.routeName,
        //   path: EditProfilePageWidget.routePath,
        //   builder: (context, params) => EditProfilePageWidget(),
        // ),
        FFRoute(
          name: EditProfileView.routeName,
          path: EditProfileView.routePath,
          builder: (context, params) => EditProfileView(),
        ),
        // FFRoute(
        //   name: SettingsPageWidget.routeName,
        //   path: SettingsPageWidget.routePath,
        //   builder: (context, params) => SettingsPageWidget(),
        // ),
        FFRoute(
          name: SettingsView.routeName,
          path: SettingsView.routePath,
          builder: (context, params) => SettingsView(),
        ),
        // FFRoute(
        //   name: PrivacyPolicyPageWidget.routeName,
        //   path: PrivacyPolicyPageWidget.routePath,
        //   builder: (context, params) => PrivacyPolicyPageWidget(),
        // ),
        FFRoute(
          name: PrivacyPolicyView.routeName,
          path: PrivacyPolicyView.routePath,
          builder: (context, params) => PrivacyPolicyView(),
        ),
        // FFRoute(
        //   name: HelpPageWidget.routeName,
        //   path: HelpPageWidget.routePath,
        //   builder: (context, params) => HelpPageWidget(),
        // ),
        FFRoute(
          name: HelpView.routeName,
          path: HelpView.routePath,
          builder: (context, params) => HelpView(),
        ),
        FFRoute(
          name: AboutUsView.routeName,
          path: AboutUsView.routePath,
          builder: (context, params) => AboutUsView(),
        ),
        // FFRoute(
        //   name: AboutUsPageWidget.routeName,
        //   path: AboutUsPageWidget.routePath,
        //   builder: (context, params) => AboutUsPageWidget(),
        // ),
        // FFRoute(
        //   name: MyGroundsPageWidget.routeName,
        //   path: MyGroundsPageWidget.routePath,
        //   builder: (context, params) => MyGroundsPageWidget(),
        // ),
        FFRoute(
          name: MyGroundsView.routeName,
          path: MyGroundsView.routePath,
          builder: (context, params) => MyGroundsView(),
        ),
        // FFRoute(
        //   name: AddGroundPageWidget.routeName,
        //   path: AddGroundPageWidget.routePath,
        //   builder: (context, params) => AddGroundPageWidget(),
        // ),
        FFRoute(
          name: AddGroundView.routeName,
          path: AddGroundView.routePath,
          builder: (context, params) => AddGroundView(),
        ),
        // FFRoute(
        //   name: GroundCategoryPageWidget.routeName,
        //   path: GroundCategoryPageWidget.routePath,
        //   builder: (context, params) => GroundCategoryPageWidget(),
        // ),
        FFRoute(
          name: GroundCategoryView.routeName,
          path: GroundCategoryView.routePath,
          builder: (context, params) => GroundCategoryView(),
        ),
        // FFRoute(
        //   name: AddPhotosPageWidget.routeName,
        //   path: AddPhotosPageWidget.routePath,
        //   builder: (context, params) => AddPhotosPageWidget(
        //     catName: params.getParam(
        //       'catName',
        //       ParamType.String,
        //     ),
        //   ),
        // ),
        FFRoute(
          name: AddPhotosView.routeName,
          path: AddPhotosView.routePath,
          builder: (context, params) => AddPhotosView(
            catName: params.getParam(
              'catName',
              ParamType.String,
            ),
          ),
        ),
        // FFRoute(
        //   name: HistoryDetailPageWidget.routeName,
        //   path: HistoryDetailPageWidget.routePath,
        //   builder: (context, params) => HistoryDetailPageWidget(
        //     detail: params.getParam(
        //       'detail',
        //       ParamType.DataStruct,
        //       isList: false,
        //       structBuilder: HistoryModleStruct.fromSerializableMap,
        //     ),
        //     isComplete: params.getParam(
        //       'isComplete',
        //       ParamType.bool,
        //     ),
        //   ),
        // ),
        FFRoute(
          name: HistoryDetailsView.routeName,
          path: HistoryDetailsView.routePath,
          builder: (context, params) => HistoryDetailsView(
            detail: params.getParam(
              'detail',
              ParamType.DataStruct,
              isList: false,
              structBuilder: HistoryModleStruct.fromSerializableMap,
            ),
            isComplete: params.getParam(
              'isComplete',
              ParamType.bool,
            ),
          ),
        ),
        // FFRoute(
        //   name: EventDetailWidget.routeName,
        //   path: EventDetailWidget.routePath,
        //   builder: (context, params) => EventDetailWidget(
        //     eventDetail: params.getParam(
        //       'eventDetail',
        //       ParamType.DataStruct,
        //       isList: false,
        //       structBuilder: EventModelStruct.fromSerializableMap,
        //     ),
        //   ),
        // ),
        FFRoute(
          name: EventDetailsView.routeName,
          path: EventDetailsView.routePath,
          builder: (context, params) => EventDetailsView(
            eventDetail: params.getParam(
              'eventDetail',
              ParamType.DataStruct,
              isList: false,
              structBuilder: EventModelStruct.fromSerializableMap,
            ),
          ),
        ),
        // FFRoute(
        //   name: BookingDetailsPageWidget.routeName,
        //   path: BookingDetailsPageWidget.routePath,
        //   builder: (context, params) => BookingDetailsPageWidget(),
        // ),
        FFRoute(
          name: EventBookingDetailsView.routeName,
          path: EventBookingDetailsView.routePath,
          builder: (context, params) => EventBookingDetailsView(),
        ),
        // FFRoute(
        //   name: MyBookingDetailPageWidget.routeName,
        //   path: MyBookingDetailPageWidget.routePath,
        //   builder: (context, params) => MyBookingDetailPageWidget(
        //     bookingDetail: params.getParam(
        //       'bookingDetail',
        //       ParamType.DataStruct,
        //       isList: false,
        //       structBuilder: HistoryModleStruct.fromSerializableMap,
        //     ),
        //     isComplete: params.getParam('isComplete', ParamType.bool),
        //   ),
        // ),
        FFRoute(
          name: MyBookingDetailsView.routeName,
          path: MyBookingDetailsView.routePath,
          builder: (context, params) => MyBookingDetailsView(
            bookingDetail: params.getParam(
              'bookingDetail',
              ParamType.DataStruct,
              isList: false,
              structBuilder: HistoryModleStruct.fromSerializableMap,
            ),
            isComplete: params.getParam('isComplete', ParamType.bool),
          ),
        ),
        // FFRoute(
        //   name: NotificationsPageWidget.routeName,
        //   path: NotificationsPageWidget.routePath,
        //   builder: (context, params) => NotificationsPageWidget(),
        // ),
        FFRoute(
          name: NotificationsView.routeName,
          path: NotificationsView.routePath,
          builder: (context, params) => NotificationsView(),
        ),
        // FFRoute(
        //   name: SearchPageWidget.routeName,
        //   path: SearchPageWidget.routePath,
        //   builder: (context, params) => SearchPageWidget(),
        // ),
        FFRoute(
          name: SearchView.routeName,
          path: SearchView.routePath,
          builder: (context, params) => SearchView(),
        ),
        // FFRoute(
        //   name: SearchResultPageWidget.routeName,
        //   path: SearchResultPageWidget.routePath,
        //   builder: (context, params) => SearchResultPageWidget(),
        // ),
        FFRoute(
          name: SearchResultView.routeName,
          path: SearchResultView.routePath,
          builder: (context, params) => SearchResultView(),
        ),
        // FFRoute(
        //   name: CategoriesPageWidget.routeName,
        //   path: CategoriesPageWidget.routePath,
        //   builder: (context, params) => CategoriesPageWidget(),
        // ),
        FFRoute(
          name: CategoriesView.routeName,
          path: CategoriesView.routePath,
          builder: (context, params) => CategoriesView(),
        ),
        // FFRoute(
        //   name: FilterPageWidget.routeName,
        //   path: FilterPageWidget.routePath,
        //   builder: (context, params) => FilterPageWidget(),
        // ),
        FFRoute(
          name: FilterView.routeName,
          path: FilterView.routePath,
          builder: (context, params) => FilterView(),
        ),
        // FFRoute(
        //   name: ViewAllPageWidget.routeName,
        //   path: ViewAllPageWidget.routePath,
        //   builder: (context, params) => ViewAllPageWidget(
        //     name: params.getParam(
        //       'name',
        //       ParamType.String,
        //     ),
        //     dataList: params.getParam<GroundModelStruct>(
        //       'dataList',
        //       ParamType.DataStruct,
        //       isList: true,
        //       structBuilder: GroundModelStruct.fromSerializableMap,
        //     ),
        //   ),
        // ),
        FFRoute(
          name: GroundsView.routeName,
          path: GroundsView.routePath,
          builder: (context, params) => GroundsView(
            name: params.getParam(
              'name',
              ParamType.String,
            ),
            dataList: params.getParam<GroundModelStruct>(
              'dataList',
              ParamType.DataStruct,
              isList: true,
              structBuilder: GroundModelStruct.fromSerializableMap,
            ),
          ),
        ),
        // FFRoute(
        //   name: GroundDetailPageWidget.routeName,
        //   path: GroundDetailPageWidget.routePath,
        //   builder: (context, params) => GroundDetailPageWidget(
        //     groundDetail: params.getParam(
        //       'groundDetail',
        //       ParamType.DataStruct,
        //       isList: false,
        //       structBuilder: GroundModelStruct.fromSerializableMap,
        //     ),
        //   ),
        // ),
        FFRoute(
          name: GroundDetailsView.routeName,
          path: GroundDetailsView.routePath,
          builder: (context, params) => GroundDetailsView(
            groundDetail: params.getParam(
              'groundDetail',
              ParamType.DataStruct,
              isList: false,
              structBuilder: GroundModelStruct.fromSerializableMap,
            ),
          ),
        ),
        // FFRoute(
        //   name: ReviewsPageWidget.routeName,
        //   path: ReviewsPageWidget.routePath,
        //   builder: (context, params) => ReviewsPageWidget(),
        // ),
        FFRoute(
          name: ReviewsView.routeName,
          path: ReviewsView.routePath,
          builder: (context, params) => ReviewsView(),
        ),
        // FFRoute(
        //   name: WriteAReviewPageWidget.routeName,
        //   path: WriteAReviewPageWidget.routePath,
        //   builder: (context, params) => WriteAReviewPageWidget(),
        // ),
        FFRoute(
          name: WriteReviewView.routeName,
          path: WriteReviewView.routePath,
          builder: (context, params) => WriteReviewView(),
        ),
        // FFRoute(
        //   name: SelectDateAndTimePageWidget.routeName,
        //   path: SelectDateAndTimePageWidget.routePath,
        //   builder: (context, params) => SelectDateAndTimePageWidget(
        //     detail: params.getParam(
        //       'detail',
        //       ParamType.DataStruct,
        //       isList: false,
        //       structBuilder: GroundModelStruct.fromSerializableMap,
        //     ),
        //   ),
        // ),
        FFRoute(
          name: SelectDateAndTimeView.routeName,
          path: SelectDateAndTimeView.routePath,
          builder: (context, params) => SelectDateAndTimeView(
            detail: params.getParam(
              'detail',
              ParamType.DataStruct,
              isList: false,
              structBuilder: GroundModelStruct.fromSerializableMap,
            ),
          ),
        ),
        // FFRoute(
        //   name: GroundBookingDetailPageWidget.routeName,
        //   path: GroundBookingDetailPageWidget.routePath,
        //   builder: (context, params) => GroundBookingDetailPageWidget(
        //     detail: params.getParam(
        //       'detail',
        //       ParamType.DataStruct,
        //       isList: false,
        //       structBuilder: GroundModelStruct.fromSerializableMap,
        //     ),
        //     date: params.getParam('date', ParamType.DateTime),
        //     time: params.getParam('time', ParamType.String),
        //   ),
        // ),
        FFRoute(
          name: BookingDetailsView.routeName,
          path: BookingDetailsView.routePath,
          builder: (context, params) => BookingDetailsView(
            detail: params.getParam(
              'detail',
              ParamType.DataStruct,
              isList: false,
              structBuilder: GroundModelStruct.fromSerializableMap,
            ),
            date: params.getParam('date', ParamType.DateTime),
            time: params.getParam('time', ParamType.String),
          ),
        ),
        // FFRoute(
        //   name: PaymentPageWidget.routeName,
        //   path: PaymentPageWidget.routePath,
        //   builder: (context, params) => PaymentPageWidget(),
        // ),
        FFRoute(
          name: PaymentView.routeName,
          path: PaymentView.routePath,
          builder: (context, params) => PaymentView(),
        ),
        // FFRoute(
        //   name: AddNewCardPageWidget.routeName,
        //   path: AddNewCardPageWidget.routePath,
        //   builder: (context, params) => AddNewCardPageWidget(),
        // ),
        FFRoute(
          name: AddNewCardView.routeName,
          path: AddNewCardView.routePath,
          builder: (context, params) => AddNewCardView(),
        ),
        // FFRoute(
        //   name: OrderPlacedPageWidget.routeName,
        //   path: OrderPlacedPageWidget.routePath,
        //   builder: (context, params) => OrderPlacedPageWidget(),
        // )
        FFRoute(
          name: OrderSuccessView.routeName,
          path: OrderSuccessView.routePath,
          builder: (context, params) => OrderSuccessView(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    StructBuilder<T>? structBuilder,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      structBuilder: structBuilder,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
