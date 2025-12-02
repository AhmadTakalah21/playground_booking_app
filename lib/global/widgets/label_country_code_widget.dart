// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:flutter/services.dart';

class LabelCountryCodeWidget extends StatefulWidget {
  const LabelCountryCodeWidget({
    super.key,
    this.width,
    this.height,
    required this.borderRadiuos,
    this.initialValue,
    this.code,
  });

  final double? width;
  final double? height;
  final double borderRadiuos;
  final String? initialValue;
  final String? code;

  @override
  State<LabelCountryCodeWidget> createState() => _LabelCountryCodeWidgetState();
}

class _LabelCountryCodeWidgetState extends State<LabelCountryCodeWidget> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: IntlPhoneField(
        showCountryFlag: false,
        dropdownIcon: Icon(
          Icons.keyboard_arrow_down,
          size: 24,
          color: FlutterFlowTheme.of(context).primaryText,
        ),
        style: FlutterFlowTheme.of(context).bodyMedium.override(
              fontFamily: 'SF Pro Display',
              fontSize: 16.0,
              letterSpacing: 0.16,
              fontWeight: FontWeight.normal,
              useGoogleFonts: false,
            ),
        dropdownIconPosition: IconPosition.trailing,
        dropdownTextStyle: FlutterFlowTheme.of(context).bodyMedium.override(
              fontFamily: 'SF Pro Display',
              fontSize: 16.0,
              letterSpacing: 0.16,
              fontWeight: FontWeight.normal,
              useGoogleFonts: false,
            ),
        dropdownDecoration:
            BoxDecoration(borderRadius: BorderRadius.circular(16)),
        initialValue: widget.initialValue ?? '',
        flagsButtonMargin: EdgeInsets.only(left: 16),
        keyboardType: TextInputType.phone,
        cursorColor: FlutterFlowTheme.of(context).primaryText,
        inputFormatters: [FilteringTextInputFormatter.allow(RegExp('[0-9]'))],
        decoration: InputDecoration(
          filled: true,
          fillColor: FlutterFlowTheme.of(context).lightGray,
          labelStyle: FlutterFlowTheme.of(context).labelMedium.override(
                fontFamily: 'SF Pro Display',
                fontSize: 16.0,
                letterSpacing: 0.16,
                useGoogleFonts: false,
              ),
          alignLabelWithHint: true,
          hintText: 'Phone number',
          hintStyle: FlutterFlowTheme.of(context).labelMedium.override(
                fontFamily: 'SF Pro Display',
                fontSize: 16.0,
                letterSpacing: 0.16,
                fontWeight: FontWeight.normal,
                useGoogleFonts: false,
              ),
          counterText: '',
          contentPadding:
              EdgeInsets.only(right: 16, top: 16, bottom: 16, left: 16),
          errorStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                fontFamily: 'SF Pro Display',
                color: FlutterFlowTheme.of(context).error,
                fontSize: 14.0,
                letterSpacing: 0.14,
                fontWeight: FontWeight.normal,
                useGoogleFonts: false,
              ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: FlutterFlowTheme.of(context).error,
              width: 1.0,
            ),
            borderRadius: BorderRadius.circular(16.0),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: FlutterFlowTheme.of(context).primaryText,
              width: 1.0,
            ),
            borderRadius: BorderRadius.circular(16.0),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(widget.borderRadiuos),
            borderSide: const BorderSide(
              color: Color(0x00000000),
              width: 1.0,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: FlutterFlowTheme.of(context).error,
              width: 1.0,
            ),
            borderRadius: BorderRadius.circular(16.0),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Color(0x00000000),
              width: 1.0,
            ),
            borderRadius: BorderRadius.circular(16.0),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(widget.borderRadiuos),
            borderSide: const BorderSide(
              color: Color(0x00000000),
              width: 1.0,
            ),
          ),
        ),
        initialCountryCode: widget.code ?? 'IN',
        validator: (num) {
          if (num == "") {
            FFAppState().update(() {
              FFAppState().isPhoneDone = false;
            });
            return "Please enter valid phone number";
          } else {
            FFAppState().update(() {
              FFAppState().isPhoneDone = true;
            });
            return "Please enter valid number ";
          }
        },
        invalidNumberMessage: "Please enter valid phone number",
        onChanged: (value) {
          FFAppState().update(() {
            FFAppState().groundPhone = value.number;
          });
        },
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onCountryChanged: (value) {
          FFAppState().update(() {
            FFAppState().groundCountryCode = value.dialCode.toString();
          });
        },
      ),
    );
  }
}
