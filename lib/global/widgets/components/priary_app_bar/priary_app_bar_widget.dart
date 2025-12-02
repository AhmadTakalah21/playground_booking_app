import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'priary_app_bar_model.dart';
export 'priary_app_bar_model.dart';

class PriaryAppBarWidget extends StatefulWidget {
  const PriaryAppBarWidget({
    super.key,
    bool? isBack,
    required this.backAction,
    required this.title,
    bool? isEdit,
    this.editAction,
  })  : this.isBack = isBack ?? false,
        this.isEdit = isEdit ?? false;

  final bool isBack;
  final Future Function()? backAction;
  final String? title;
  final bool isEdit;
  final Future Function()? editAction;

  @override
  State<PriaryAppBarWidget> createState() => _PriaryAppBarWidgetState();
}

class _PriaryAppBarWidgetState extends State<PriaryAppBarWidget> {
  late PriaryAppBarModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PriaryAppBarModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
            valueOrDefault<double>(
              widget.isBack ? 15.0 : 20.0,
              0.0,
            ),
            16.0,
            20.0,
            24.0),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            if (widget.isBack)
              InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  await widget.backAction?.call();
                },
                child: Container(
                  decoration: BoxDecoration(),
                  child: Padding(
                    padding: EdgeInsets.all(5.0),
                    child: SvgPicture.asset(
                      Theme.of(context).brightness == Brightness.dark
                          ? 'assets/images/arrow_d.svg'
                          : 'assets/images/arrow_l.svg',
                      width: 24.0,
                      height: 24.0,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            if (widget.isBack)
              Container(
                width: 11.0,
                decoration: BoxDecoration(),
              ),
            Expanded(
              child: Text(
                valueOrDefault<String>(
                  widget.title,
                  'Title',
                ),
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'SF Pro Display',
                      fontSize: 28.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
            if (widget.isEdit)
              InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  await widget.editAction?.call();
                },
                child: Container(
                  decoration: BoxDecoration(),
                  child: Padding(
                    padding: EdgeInsets.all(5.0),
                    child: SvgPicture.asset(
                      Theme.of(context).brightness == Brightness.dark
                          ? 'assets/images/edit_d.svg'
                          : 'assets/images/edit_l.svg',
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
    );
  }
}
