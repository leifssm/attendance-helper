import 'package:dart_mappable/dart_mappable.dart';

part 'record_model.mapper.dart';

@MappableClass()
class Testy with TestyMappable {
  Testy({required this.name, required this.age});

  final String name;
  final int age;

  static final fromJson = TestyMapper.fromJson;
}
