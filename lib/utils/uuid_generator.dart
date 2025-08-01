import 'package:uuid/uuid.dart';

class UUIDGenerator {
  static String generate() {
    final uuid = Uuid();
    return uuid.v4();
  }
}
