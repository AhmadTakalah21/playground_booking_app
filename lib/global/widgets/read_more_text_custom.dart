// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:readmore/readmore.dart';

class ReadMoreTextCustom extends StatefulWidget {
  const ReadMoreTextCustom({
    super.key,
    this.width,
    this.height,
    required this.text,
  });

  final double? width;
  final double? height;
  final String text;

  @override
  State<ReadMoreTextCustom> createState() => _ReadMoreTextCustomState();
}

class _ReadMoreTextCustomState extends State<ReadMoreTextCustom> {
  @override
  Widget build(BuildContext context) {
    return ReadMoreText(
      widget.text,
      // 'The biggest persuader for buying an Adirondack chairs is their ability to deliver a heavy dose of comfort and support. The Adirondack chair was designed for comfort,',
      style: FlutterFlowTheme.of(context).bodyMedium.override(
            fontFamily: 'SF Pro Display',
            fontSize: 16,
            letterSpacing: 0.16,
            fontWeight: FontWeight.normal,
            useGoogleFonts: false,
          ),
      trimMode: TrimMode.Line,
      trimLines: 3,
      colorClickableText: FlutterFlowTheme.of(context).primaryText,
      trimCollapsedText: 'Read more',
      trimExpandedText: ' Read less',
      lessStyle: FlutterFlowTheme.of(context).bodyMedium.override(
            fontFamily: 'SF Pro Display',
            color: FlutterFlowTheme.of(context).primary,
            fontSize: 16,
            letterSpacing: 0.0,
            fontWeight: FontWeight.w600,
            useGoogleFonts: false,
          ),
      moreStyle: FlutterFlowTheme.of(context).bodyMedium.override(
            fontFamily: 'SF Pro Display',
            color: FlutterFlowTheme.of(context).primary,
            fontSize: 16,
            letterSpacing: 0.0,
            fontWeight: FontWeight.w600,
            useGoogleFonts: false,
          ),
    );
  }
}
