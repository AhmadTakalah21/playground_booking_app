// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class HistoryModleStruct extends BaseStruct {
  HistoryModleStruct({
    String? image,
    String? name,
    String? address,
    String? date,
    String? price,
  })  : _image = image,
        _name = name,
        _address = address,
        _date = date,
        _price = price;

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

  // "address" field.
  String? _address;
  String get address => _address ?? '';
  set address(String? val) => _address = val;

  bool hasAddress() => _address != null;

  // "date" field.
  String? _date;
  String get date => _date ?? '';
  set date(String? val) => _date = val;

  bool hasDate() => _date != null;

  // "price" field.
  String? _price;
  String get price => _price ?? '';
  set price(String? val) => _price = val;

  bool hasPrice() => _price != null;

  static HistoryModleStruct fromMap(Map<String, dynamic> data) =>
      HistoryModleStruct(
        image: data['image'] as String?,
        name: data['name'] as String?,
        address: data['address'] as String?,
        date: data['date'] as String?,
        price: data['price'] as String?,
      );

  static HistoryModleStruct? maybeFromMap(dynamic data) => data is Map
      ? HistoryModleStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'image': _image,
        'name': _name,
        'address': _address,
        'date': _date,
        'price': _price,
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
        'address': serializeParam(
          _address,
          ParamType.String,
        ),
        'date': serializeParam(
          _date,
          ParamType.String,
        ),
        'price': serializeParam(
          _price,
          ParamType.String,
        ),
      }.withoutNulls;

  static HistoryModleStruct fromSerializableMap(Map<String, dynamic> data) =>
      HistoryModleStruct(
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
        address: deserializeParam(
          data['address'],
          ParamType.String,
          false,
        ),
        date: deserializeParam(
          data['date'],
          ParamType.String,
          false,
        ),
        price: deserializeParam(
          data['price'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'HistoryModleStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is HistoryModleStruct &&
        image == other.image &&
        name == other.name &&
        address == other.address &&
        date == other.date &&
        price == other.price;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([image, name, address, date, price]);
}

HistoryModleStruct createHistoryModleStruct({
  String? image,
  String? name,
  String? address,
  String? date,
  String? price,
}) =>
    HistoryModleStruct(
      image: image,
      name: name,
      address: address,
      date: date,
      price: price,
    );
