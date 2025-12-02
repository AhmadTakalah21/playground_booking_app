import 'package:playground_booking_app/features/bookings/view/bookings_view.dart';
import 'package:playground_booking_app/features/events/view/events_view.dart';
import 'package:playground_booking_app/features/history/view/history_view.dart';
import 'package:playground_booking_app/features/home/view/home_view.dart';
import 'package:playground_booking_app/features/profile/view/profile/profile_view.dart';

import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'dashboard_view_model.dart';
export 'dashboard_view_model.dart';

class NavBarItem {
  final FlutterFlowModel model;
  final Widget view;
  final String selectedIcon;
  final String unSelectedIcon;
  final String title;
  NavBarItem(
    this.model,
    this.view,
    this.selectedIcon,
    this.unSelectedIcon,
    this.title,
  );
}

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});
  static String routeName = 'HomePage';
  static String routePath = '/homePage';

  @override
  Widget build(BuildContext context) {
    return const DashboardPage();
  }
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late DashboardViewModel _model;
  int currentIndex = 0;

  late final navBarItems = [
    NavBarItem(_model.homeViewModel, HomeView(), 'assets/images/home_f.svg',
        'assets/images/home_u.svg', 'Home'),
    NavBarItem(
        _model.bookingsViewModel,
        BookingsView(),
        'assets/images/booking_f.svg',
        'assets/images/booking_u.svg',
        'Bookings'),
    NavBarItem(_model.eventsViewModel, EventsView(),
        'assets/images/event_f.svg', 'assets/images/event_u.svg', 'events'),
    NavBarItem(
        _model.historyViewModel,
        HistoryView(),
        'assets/images/history_f.svg',
        'assets/images/history_u.svg',
        'history'),
    NavBarItem(
        _model.profileViewModel,
        ProfileView(),
        'assets/images/profile_f.svg',
        'assets/images/profile_u.svg',
        'profile'),
  ];

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DashboardViewModel());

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
            children: [_buildView(), _buildNavbar()],
          ),
        ),
      ),
    );
  }

  Widget _buildView() {
    return Expanded(
      child: Builder(
        builder: (context) {
          return wrapWithModel(
            model: navBarItems[currentIndex].model,
            updateCallback: () => safeSetState(() {}),
            child: navBarItems[currentIndex].view,
          );
        },
      ),
    );
  }

  Widget _buildNavbar() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).primaryBackground,
        boxShadow: [
          BoxShadow(
            blurRadius: 16.0,
            color: FlutterFlowTheme.of(context).boxShadowColor,
            offset: Offset(
              0.0,
              -6.0,
            ),
            spreadRadius: 0.0,
          )
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ...List.generate(
            navBarItems.length,
            (index) {
              final item = navBarItems[index];
              return _buildNavItem(item, index);
            },
          )
        ],
      ),
    );
  }

  Widget _buildNavItem(NavBarItem item, int index) {
    return Expanded(
      child: InkWell(
        splashColor: Colors.transparent,
        focusColor: Colors.transparent,
        hoverColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: () {
          setState(() {
            currentIndex = index;
          });
        },
        child: Container(
          decoration: BoxDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Builder(
                builder: (context) {
                  if (currentIndex == index) {
                    return SvgPicture.asset(
                      item.selectedIcon,
                      width: 24.0,
                      height: 24.0,
                      fit: BoxFit.cover,
                    );
                  } else {
                    return SvgPicture.asset(
                      item.unSelectedIcon,
                      width: 24.0,
                      height: 24.0,
                      fit: BoxFit.cover,
                    );
                  }
                },
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 7.0, 0.0, 0.0),
                child: Text(
                  item.title,
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'SF Pro Display',
                        color: currentIndex == index
                            ? FlutterFlowTheme.of(context).primary
                            : FlutterFlowTheme.of(context).secondaryText,
                        fontSize: 14.0,
                        letterSpacing: 0.14,
                        fontWeight: FontWeight.normal,
                        lineHeight: 1.5,
                      ),
                ),
              ),
            ]
                .addToStart(SizedBox(height: 22.0))
                .addToEnd(SizedBox(height: 20.0)),
          ),
        ),
      ),
    );
  }
}
