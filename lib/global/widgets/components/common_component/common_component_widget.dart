import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'common_component_model.dart';
export 'common_component_model.dart';

class CommonComponentWidget extends StatefulWidget {
  const CommonComponentWidget({
    super.key,
    required this.imageHeight,
    required this.image,
    required this.name,
    required this.address,
    required this.imageList,
    required this.tapAction,
    required this.km,
  });

  final int? imageHeight;
  final String? image;
  final String? name;
  final String? address;
  final List<CategorieModelStruct>? imageList;
  final Future Function()? tapAction;
  final String? km;

  @override
  State<CommonComponentWidget> createState() => _CommonComponentWidgetState();
}

class _CommonComponentWidgetState extends State<CommonComponentWidget> {
  late CommonComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CommonComponentModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        await widget.tapAction?.call();
      },
      child: Container(
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(16.0),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: widget.imageHeight?.toDouble(),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: Image.network(
                        widget.image!,
                      ).image,
                    ),
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                ),
                if (widget.km != null && widget.km != '')
                  Align(
                    alignment: AlignmentDirectional(1.0, -1.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 12.0, 0.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: FlutterFlowTheme.of(context).white,
                          borderRadius: BorderRadius.circular(24.0),
                          shape: BoxShape.rectangle,
                        ),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              8.0, 3.0, 8.0, 3.0),
                          child: Text(
                            valueOrDefault<String>(
                              widget.km,
                              'km',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  color: FlutterFlowTheme.of(context).black,
                                  fontSize: 12.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.normal,
                                  lineHeight: 1.5,
                                ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(
                  valueOrDefault<double>(
                    widget.imageList != null && (widget.imageList)!.isNotEmpty
                        ? 16.0
                        : 8.0,
                    0.0,
                  ),
                  valueOrDefault<double>(
                    widget.imageList != null && (widget.imageList)!.isNotEmpty
                        ? 16.0
                        : 8.0,
                    0.0,
                  ),
                  valueOrDefault<double>(
                    widget.imageList != null && (widget.imageList)!.isNotEmpty
                        ? 16.0
                        : 8.0,
                    0.0,
                  ),
                  16.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          valueOrDefault<String>(
                            widget.name,
                            'name',
                          ),
                          maxLines: 1,
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'SF Pro Display',
                                    fontSize: 18.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    lineHeight: 1.5,
                                  ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 4.0, 0.0, 0.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              SvgPicture.asset(
                                Theme.of(context).brightness == Brightness.dark
                                    ? 'assets/images/location_d.svg'
                                    : 'assets/images/location_l.svg',
                                width: 20.0,
                                height: 20.0,
                                fit: BoxFit.cover,
                              ),
                              Container(
                                width: 8.0,
                                decoration: BoxDecoration(),
                              ),
                              Text(
                                valueOrDefault<String>(
                                  widget.address,
                                  'address',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      fontSize: 14.0,
                                      letterSpacing: 0.14,
                                      fontWeight: FontWeight.normal,
                                      lineHeight: 1.5,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (widget.imageList != null &&
                      (widget.imageList)!.isNotEmpty)
                    Builder(
                      builder: (context) {
                        final imageList = widget.imageList!.toList();

                        return Row(
                          mainAxisSize: MainAxisSize.max,
                          children:
                              List.generate(imageList.length, (imageListIndex) {
                            final imageListItem = imageList[imageListIndex];
                            return SvgPicture.network(
                              imageListItem.image,
                              width: 24.0,
                              height: 24.0,
                              fit: BoxFit.cover,
                            );
                          }).divide(SizedBox(width: 8.0)),
                        );
                      },
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
