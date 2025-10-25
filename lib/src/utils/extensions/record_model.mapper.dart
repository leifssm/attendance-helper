// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'record_model.dart';

class TestyMapper extends ClassMapperBase<Testy> {
  TestyMapper._();

  static TestyMapper? _instance;
  static TestyMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = TestyMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'Testy';

  static String _$name(Testy v) => v.name;
  static const Field<Testy, String> _f$name = Field('name', _$name);
  static int _$age(Testy v) => v.age;
  static const Field<Testy, int> _f$age = Field('age', _$age);

  @override
  final MappableFields<Testy> fields = const {
    #name: _f$name,
    #age: _f$age,
  };

  static Testy _instantiate(DecodingData data) {
    return Testy(name: data.dec(_f$name), age: data.dec(_f$age));
  }

  @override
  final Function instantiate = _instantiate;

  static Testy fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<Testy>(map);
  }

  static Testy fromJson(String json) {
    return ensureInitialized().decodeJson<Testy>(json);
  }
}

mixin TestyMappable {
  String toJson() {
    return TestyMapper.ensureInitialized().encodeJson<Testy>(this as Testy);
  }

  Map<String, dynamic> toMap() {
    return TestyMapper.ensureInitialized().encodeMap<Testy>(this as Testy);
  }

  TestyCopyWith<Testy, Testy, Testy> get copyWith =>
      _TestyCopyWithImpl<Testy, Testy>(this as Testy, $identity, $identity);
  @override
  String toString() {
    return TestyMapper.ensureInitialized().stringifyValue(this as Testy);
  }

  @override
  bool operator ==(Object other) {
    return TestyMapper.ensureInitialized().equalsValue(this as Testy, other);
  }

  @override
  int get hashCode {
    return TestyMapper.ensureInitialized().hashValue(this as Testy);
  }
}

extension TestyValueCopy<$R, $Out> on ObjectCopyWith<$R, Testy, $Out> {
  TestyCopyWith<$R, Testy, $Out> get $asTesty =>
      $base.as((v, t, t2) => _TestyCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class TestyCopyWith<$R, $In extends Testy, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({String? name, int? age});
  TestyCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _TestyCopyWithImpl<$R, $Out> extends ClassCopyWithBase<$R, Testy, $Out>
    implements TestyCopyWith<$R, Testy, $Out> {
  _TestyCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<Testy> $mapper = TestyMapper.ensureInitialized();
  @override
  $R call({String? name, int? age}) => $apply(FieldCopyWithData(
      {if (name != null) #name: name, if (age != null) #age: age}));
  @override
  Testy $make(CopyWithData data) => Testy(
      name: data.get(#name, or: $value.name),
      age: data.get(#age, or: $value.age));

  @override
  TestyCopyWith<$R2, Testy, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _TestyCopyWithImpl<$R2, $Out2>($value, $cast, t);
}
