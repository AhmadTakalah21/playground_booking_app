// ignore_for_file: unnecessary_getters_setters


import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class GroundModelStruct extends BaseStruct {
  GroundModelStruct({
    String? image,
    String? name,
    String? address,
    String? km,
    List<CategorieModelStruct>? categoriesList,
  })  : _image = image,
        _name = name,
        _address = address,
        _km = km,
        _categoriesList = categoriesList;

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

  // "km" field.
  String? _km;
  String get km => _km ?? '';
  set km(String? val) => _km = val;

  bool hasKm() => _km != null;

  // "categoriesList" field.
  List<CategorieModelStruct>? _categoriesList;
  List<CategorieModelStruct> get categoriesList => _categoriesList ?? const [];
  set categoriesList(List<CategorieModelStruct>? val) => _categoriesList = val;

  void updateCategoriesList(Function(List<CategorieModelStruct>) updateFn) {
    updateFn(_categoriesList ??= []);
  }

  bool hasCategoriesList() => _categoriesList != null;

  static GroundModelStruct fromMap(Map<String, dynamic> data) =>
      GroundModelStruct(
        image: data['image'] as String?,
        name: data['name'] as String?,
        address: data['address'] as String?,
        km: data['km'] as String?,
        categoriesList: getStructList(
          data['categoriesList'],
          CategorieModelStruct.fromMap,
        ),
      );

  static GroundModelStruct? maybeFromMap(dynamic data) => data is Map
      ? GroundModelStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'image': _image,
        'name': _name,
        'address': _address,
        'km': _km,
        'categoriesList': _categoriesList?.map((e) => e.toMap()).toList(),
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
        'km': serializeParam(
          _km,
          ParamType.String,
        ),
        'categoriesList': serializeParam(
          _categoriesList,
          ParamType.DataStruct,
          isList: true,
        ),
      }.withoutNulls;

  static GroundModelStruct fromSerializableMap(Map<String, dynamic> data) =>
      GroundModelStruct(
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
        km: deserializeParam(
          data['km'],
          ParamType.String,
          false,
        ),
        categoriesList: deserializeStructParam<CategorieModelStruct>(
          data['categoriesList'],
          ParamType.DataStruct,
          true,
          structBuilder: CategorieModelStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'GroundModelStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is GroundModelStruct &&
        image == other.image &&
        name == other.name &&
        address == other.address &&
        km == other.km &&
        listEquality.equals(categoriesList, other.categoriesList);
  }

  @override
  int get hashCode =>
      const ListEquality().hash([image, name, address, km, categoriesList]);
}

GroundModelStruct createGroundModelStruct({
  String? image,
  String? name,
  String? address,
  String? km,
}) =>
    GroundModelStruct(
      image: image,
      name: name,
      address: address,
      km: km,
    );
