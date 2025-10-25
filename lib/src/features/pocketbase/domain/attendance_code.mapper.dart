// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'attendance_code.dart';

class AttendanceCodeMapper extends ClassMapperBase<AttendanceCode> {
  AttendanceCodeMapper._();

  static AttendanceCodeMapper? _instance;
  static AttendanceCodeMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = AttendanceCodeMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'AttendanceCode';

  static String _$id(AttendanceCode v) => v.id;
  static const Field<AttendanceCode, String> _f$id = Field('id', _$id);
  static int _$attendanceId(AttendanceCode v) => v.attendanceId;
  static const Field<AttendanceCode, int> _f$attendanceId =
      Field('attendanceId', _$attendanceId);
  static DateTime _$forDate(AttendanceCode v) => v.forDate;
  static const Field<AttendanceCode, DateTime> _f$forDate =
      Field('forDate', _$forDate);
  static bool _$scanned(AttendanceCode v) => v.scanned;
  static const Field<AttendanceCode, bool> _f$scanned =
      Field('scanned', _$scanned);

  @override
  final MappableFields<AttendanceCode> fields = const {
    #id: _f$id,
    #attendanceId: _f$attendanceId,
    #forDate: _f$forDate,
    #scanned: _f$scanned,
  };

  static AttendanceCode _instantiate(DecodingData data) {
    return AttendanceCode(
        id: data.dec(_f$id),
        attendanceId: data.dec(_f$attendanceId),
        forDate: data.dec(_f$forDate),
        scanned: data.dec(_f$scanned));
  }

  @override
  final Function instantiate = _instantiate;

  static AttendanceCode fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<AttendanceCode>(map);
  }

  static AttendanceCode fromJson(String json) {
    return ensureInitialized().decodeJson<AttendanceCode>(json);
  }
}

mixin AttendanceCodeMappable {
  String toJson() {
    return AttendanceCodeMapper.ensureInitialized()
        .encodeJson<AttendanceCode>(this as AttendanceCode);
  }

  Map<String, dynamic> toMap() {
    return AttendanceCodeMapper.ensureInitialized()
        .encodeMap<AttendanceCode>(this as AttendanceCode);
  }

  AttendanceCodeCopyWith<AttendanceCode, AttendanceCode, AttendanceCode>
      get copyWith =>
          _AttendanceCodeCopyWithImpl<AttendanceCode, AttendanceCode>(
              this as AttendanceCode, $identity, $identity);
  @override
  String toString() {
    return AttendanceCodeMapper.ensureInitialized()
        .stringifyValue(this as AttendanceCode);
  }

  @override
  bool operator ==(Object other) {
    return AttendanceCodeMapper.ensureInitialized()
        .equalsValue(this as AttendanceCode, other);
  }

  @override
  int get hashCode {
    return AttendanceCodeMapper.ensureInitialized()
        .hashValue(this as AttendanceCode);
  }
}

extension AttendanceCodeValueCopy<$R, $Out>
    on ObjectCopyWith<$R, AttendanceCode, $Out> {
  AttendanceCodeCopyWith<$R, AttendanceCode, $Out> get $asAttendanceCode =>
      $base.as((v, t, t2) => _AttendanceCodeCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class AttendanceCodeCopyWith<$R, $In extends AttendanceCode, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({String? id, int? attendanceId, DateTime? forDate, bool? scanned});
  AttendanceCodeCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _AttendanceCodeCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, AttendanceCode, $Out>
    implements AttendanceCodeCopyWith<$R, AttendanceCode, $Out> {
  _AttendanceCodeCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<AttendanceCode> $mapper =
      AttendanceCodeMapper.ensureInitialized();
  @override
  $R call({String? id, int? attendanceId, DateTime? forDate, bool? scanned}) =>
      $apply(FieldCopyWithData({
        if (id != null) #id: id,
        if (attendanceId != null) #attendanceId: attendanceId,
        if (forDate != null) #forDate: forDate,
        if (scanned != null) #scanned: scanned
      }));
  @override
  AttendanceCode $make(CopyWithData data) => AttendanceCode(
      id: data.get(#id, or: $value.id),
      attendanceId: data.get(#attendanceId, or: $value.attendanceId),
      forDate: data.get(#forDate, or: $value.forDate),
      scanned: data.get(#scanned, or: $value.scanned));

  @override
  AttendanceCodeCopyWith<$R2, AttendanceCode, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _AttendanceCodeCopyWithImpl<$R2, $Out2>($value, $cast, t);
}
