// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EventModelStruct extends BaseStruct {
  EventModelStruct({
    String? image,
    String? name,
    String? registration,
  })  : _image = image,
        _name = name,
        _registration = registration;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  set image(String? val) => _image = val;

  bool hasImage() => _image != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "registration" field.
  String? _registration;
  String get registration => _registration ?? '';
  set registration(String? val) => _registration = val;

  bool hasRegistration() => _registration != null;

  static EventModelStruct fromMap(Map<String, dynamic> data) =>
      EventModelStruct(
        image: data['image'] as String?,
        name: data['name'] as String?,
        registration: data['registration'] as String?,
      );

  static EventModelStruct? maybeFromMap(dynamic data) => data is Map
      ? EventModelStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'image': _image,
        'name': _name,
        'registration': _registration,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'image': serializeParam(
          _image,
          ParamType.String,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'registration': serializeParam(
          _registration,
          ParamType.String,
        ),
      }.withoutNulls;

  static EventModelStruct fromSerializableMap(Map<String, dynamic> data) =>
      EventModelStruct(
        image: deserializeParam(
          data['image'],
          ParamType.String,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        registration: deserializeParam(
          data['registration'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'EventModelStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is EventModelStruct &&
        image == other.image &&
        name == other.name &&
        registration == other.registration;
  }

  @override
  int get hashCode => const ListEquality().hash([image, name, registration]);
}

EventModelStruct createEventModelStruct({
  String? image,
  String? name,
  String? registration,
}) =>
    EventModelStruct(
      image: image,
      name: name,
      registration: registration,
    );
