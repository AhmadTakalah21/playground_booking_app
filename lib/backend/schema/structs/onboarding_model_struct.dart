// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class OnboardingModelStruct extends BaseStruct {
  OnboardingModelStruct({
    String? bgImage,
    String? image,
    String? title,
    String? subTitle,
  })  : _bgImage = bgImage,
        _image = image,
        _title = title,
        _subTitle = subTitle;

  // "bgImage" field.
  String? _bgImage;
  String get bgImage => _bgImage ?? '';
  set bgImage(String? val) => _bgImage = val;

  bool hasBgImage() => _bgImage != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  set image(String? val) => _image = val;

  bool hasImage() => _image != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  set title(String? val) => _title = val;

  bool hasTitle() => _title != null;

  // "subTitle" field.
  String? _subTitle;
  String get subTitle => _subTitle ?? '';
  set subTitle(String? val) => _subTitle = val;

  bool hasSubTitle() => _subTitle != null;

  static OnboardingModelStruct fromMap(Map<String, dynamic> data) =>
      OnboardingModelStruct(
        bgImage: data['bgImage'] as String?,
        image: data['image'] as String?,
        title: data['title'] as String?,
        subTitle: data['subTitle'] as String?,
      );

  static OnboardingModelStruct? maybeFromMap(dynamic data) => data is Map
      ? OnboardingModelStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'bgImage': _bgImage,
        'image': _image,
        'title': _title,
        'subTitle': _subTitle,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'bgImage': serializeParam(
          _bgImage,
          ParamType.String,
        ),
        'image': serializeParam(
          _image,
          ParamType.String,
        ),
        'title': serializeParam(
          _title,
          ParamType.String,
        ),
        'subTitle': serializeParam(
          _subTitle,
          ParamType.String,
        ),
      }.withoutNulls;

  static OnboardingModelStruct fromSerializableMap(Map<String, dynamic> data) =>
      OnboardingModelStruct(
        bgImage: deserializeParam(
          data['bgImage'],
          ParamType.String,
          false,
        ),
        image: deserializeParam(
          data['image'],
          ParamType.String,
          false,
        ),
        title: deserializeParam(
          data['title'],
          ParamType.String,
          false,
        ),
        subTitle: deserializeParam(
          data['subTitle'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'OnboardingModelStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is OnboardingModelStruct &&
        bgImage == other.bgImage &&
        image == other.image &&
        title == other.title &&
        subTitle == other.subTitle;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([bgImage, image, title, subTitle]);
}

OnboardingModelStruct createOnboardingModelStruct({
  String? bgImage,
  String? image,
  String? title,
  String? subTitle,
}) =>
    OnboardingModelStruct(
      bgImage: bgImage,
      image: image,
      title: title,
      subTitle: subTitle,
    );
