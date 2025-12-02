// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MyGroundModelStruct extends BaseStruct {
  MyGroundModelStruct({
    List<String>? images,
    String? name,
    String? time,
    bool? isAdd,
  })  : _images = images,
        _name = name,
        _time = time,
        _isAdd = isAdd;

  // "images" field.
  List<String>? _images;
  List<String> get images => _images ?? const [];
  set images(List<String>? val) => _images = val;

  void updateImages(Function(List<String>) updateFn) {
    updateFn(_images ??= []);
  }

  bool hasImages() => _images != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "time" field.
  String? _time;
  String get time => _time ?? '';
  set time(String? val) => _time = val;

  bool hasTime() => _time != null;

  // "isAdd" field.
  bool? _isAdd;
  bool get isAdd => _isAdd ?? false;
  set isAdd(bool? val) => _isAdd = val;

  bool hasIsAdd() => _isAdd != null;

  static MyGroundModelStruct fromMap(Map<String, dynamic> data) =>
      MyGroundModelStruct(
        images: getDataList(data['images']),
        name: data['name'] as String?,
        time: data['time'] as String?,
        isAdd: data['isAdd'] as bool?,
      );

  static MyGroundModelStruct? maybeFromMap(dynamic data) => data is Map
      ? MyGroundModelStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'images': _images,
        'name': _name,
        'time': _time,
        'isAdd': _isAdd,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'images': serializeParam(
          _images,
          ParamType.String,
          isList: true,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'time': serializeParam(
          _time,
          ParamType.String,
        ),
        'isAdd': serializeParam(
          _isAdd,
          ParamType.bool,
        ),
      }.withoutNulls;

  static MyGroundModelStruct fromSerializableMap(Map<String, dynamic> data) =>
      MyGroundModelStruct(
        images: deserializeParam<String>(
          data['images'],
          ParamType.String,
          true,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        time: deserializeParam(
          data['time'],
          ParamType.String,
          false,
        ),
        isAdd: deserializeParam(
          data['isAdd'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'MyGroundModelStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is MyGroundModelStruct &&
        listEquality.equals(images, other.images) &&
        name == other.name &&
        time == other.time &&
        isAdd == other.isAdd;
  }

  @override
  int get hashCode => const ListEquality().hash([images, name, time, isAdd]);
}

MyGroundModelStruct createMyGroundModelStruct({
  String? name,
  String? time,
  bool? isAdd,
}) =>
    MyGroundModelStruct(
      name: name,
      time: time,
      isAdd: isAdd,
    );
