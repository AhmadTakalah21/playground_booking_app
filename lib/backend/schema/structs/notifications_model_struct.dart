// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class NotificationsModelStruct extends BaseStruct {
  NotificationsModelStruct({
    String? message,
    String? time,
  })  : _message = message,
        _time = time;

  // "message" field.
  String? _message;
  String get message => _message ?? '';
  set message(String? val) => _message = val;

  bool hasMessage() => _message != null;

  // "time" field.
  String? _time;
  String get time => _time ?? '';
  set time(String? val) => _time = val;

  bool hasTime() => _time != null;

  static NotificationsModelStruct fromMap(Map<String, dynamic> data) =>
      NotificationsModelStruct(
        message: data['message'] as String?,
        time: data['time'] as String?,
      );

  static NotificationsModelStruct? maybeFromMap(dynamic data) => data is Map
      ? NotificationsModelStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'message': _message,
        'time': _time,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'message': serializeParam(
          _message,
          ParamType.String,
        ),
        'time': serializeParam(
          _time,
          ParamType.String,
        ),
      }.withoutNulls;

  static NotificationsModelStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      NotificationsModelStruct(
        message: deserializeParam(
          data['message'],
          ParamType.String,
          false,
        ),
        time: deserializeParam(
          data['time'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'NotificationsModelStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is NotificationsModelStruct &&
        message == other.message &&
        time == other.time;
  }

  @override
  int get hashCode => const ListEquality().hash([message, time]);
}

NotificationsModelStruct createNotificationsModelStruct({
  String? message,
  String? time,
}) =>
    NotificationsModelStruct(
      message: message,
      time: time,
    );
