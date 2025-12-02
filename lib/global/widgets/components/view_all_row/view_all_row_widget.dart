import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'view_all_row_model.dart';
export 'view_all_row_model.dart';

class ViewAllRowWidget extends StatefulWidget {
  const ViewAllRowWidget({
    super.key,
    required this.title,
    required this.viewAllAction,
    String? viewAllText,
  }) : this.viewAllText = viewAllText ?? 'View all';

  final String? title;
  final Future Function()? viewAllAction;
  final String viewAllText;

  @override
  State<ViewAllRowWidget> createState() => _ViewAllRowWidgetState();
}

class _ViewAllRowWidgetState extends State<ViewAllRowWidget> {
  late ViewAllRowModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ViewAllRowModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      children: [
        Expanded(
          child: Text(
            valueOrDefault<String>(
              widget.title,
              'title',
            ),
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'SF Pro Display',
                  fontSize: 20.0,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.bold,
                  lineHeight: 1.5,
                ),
          ),
        ),
        InkWell(
          splashColor: Colors.transparent,
          focusColor: Colors.transparent,
          hoverColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () async {
            await widget.viewAllAction?.call();
          },
          child: Container(
            decoration: BoxDecoration(),
            child: Padding(
              padding: EdgeInsets.all(5.0),
              child: Text(
                widget.viewAllText,
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'SF Pro Display',
                      color: FlutterFlowTheme.of(context).secondaryText,
                      fontSize: 16.0,
                      letterSpacing: 0.16,
                      fontWeight: FontWeight.normal,
                      lineHeight: 1.5,
                    ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
