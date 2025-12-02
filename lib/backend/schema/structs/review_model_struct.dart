// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ReviewModelStruct extends BaseStruct {
  ReviewModelStruct({
    String? image,
    String? name,
    String? time,
    String? rating,
    String? review,
  })  : _image = image,
        _name = name,
        _time = time,
        _rating = rating,
        _review = review;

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

  // "time" field.
  String? _time;
  String get time => _time ?? '';
  set time(String? val) => _time = val;

  bool hasTime() => _time != null;

  // "rating" field.
  String? _rating;
  String get rating => _rating ?? '';
  set rating(String? val) => _rating = val;

  bool hasRating() => _rating != null;

  // "review" field.
  String? _review;
  String get review => _review ?? '';
  set review(String? val) => _review = val;

  bool hasReview() => _review != null;

  static ReviewModelStruct fromMap(Map<String, dynamic> data) =>
      ReviewModelStruct(
        image: data['image'] as String?,
        name: data['name'] as String?,
        time: data['time'] as String?,
        rating: data['rating'] as String?,
        review: data['review'] as String?,
      );

  static ReviewModelStruct? maybeFromMap(dynamic data) => data is Map
      ? ReviewModelStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'image': _image,
        'name': _name,
        'time': _time,
        'rating': _rating,
        'review': _review,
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
        'time': serializeParam(
          _time,
          ParamType.String,
        ),
        'rating': serializeParam(
          _rating,
          ParamType.String,
        ),
        'review': serializeParam(
          _review,
          ParamType.String,
        ),
      }.withoutNulls;

  static ReviewModelStruct fromSerializableMap(Map<String, dynamic> data) =>
      ReviewModelStruct(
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
        time: deserializeParam(
          data['time'],
          ParamType.String,
          false,
        ),
        rating: deserializeParam(
          data['rating'],
          ParamType.String,
          false,
        ),
        review: deserializeParam(
          data['review'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ReviewModelStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ReviewModelStruct &&
        image == other.image &&
        name == other.name &&
        time == other.time &&
        rating == other.rating &&
        review == other.review;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([image, name, time, rating, review]);
}

ReviewModelStruct createReviewModelStruct({
  String? image,
  String? name,
  String? time,
  String? rating,
  String? review,
}) =>
    ReviewModelStruct(
      image: image,
      name: name,
      time: time,
      rating: rating,
      review: review,
    );
