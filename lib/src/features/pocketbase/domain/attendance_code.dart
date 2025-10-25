import 'package:dart_mappable/dart_mappable.dart';

part 'attendance_code.mapper.dart';

@MappableClass()
class AttendanceCode with AttendanceCodeMappable {
  final String id;
  final int attendanceId;
  final DateTime forDate;
  final bool scanned;

  const AttendanceCode({
    required this.id,
    required this.attendanceId,
    required this.forDate,
    required this.scanned,
  });

  static final fromMap = AttendanceCodeMapper.fromMap;
}
