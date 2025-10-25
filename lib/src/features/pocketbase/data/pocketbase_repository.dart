import 'package:attendance_helper/src/features/pocketbase/domain/attendance_code.dart';
import 'package:pocketbase/pocketbase.dart';

class PocketBaseRepository {
  static PocketBase? _globalPb;
  final PocketBase _pb = _ensureInitialized();

  PocketBaseRepository();

  static PocketBase _ensureInitialized() {
    if (_globalPb == null) {
      _globalPb = PocketBase('http://127.0.0.1:8090');
      _globalPb!
          .collection("_superusers")
          .authWithPassword(
            "leif@moerstad.no",
            "4tY5jFs28IXNv5a8C7dLNaRVE#B8QPwmYeDIN3SY#X5B",
          );
    }

    return _globalPb!;
  }

  Future<AttendanceCode?> getAttendanceCode() async {
    final record = await _pb.collection('attendances').getList(perPage: 1);

    return record.items.first.parse(AttendanceCode.fromMap);
  }

  Future<List<AttendanceCode>> getAllAttendanceCodes() async {
    final records = await _pb.collection('attendances').getFullList();
    // print(records);
    return [for (final record in records) record.parse(AttendanceCode.fromMap)];
  }
}

extension ParseModel on RecordModel {
  T parse<T>(T Function(Map<String, dynamic>) fromMap) {
    return fromMap(data);
  }
}
