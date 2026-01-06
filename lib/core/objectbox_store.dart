import 'package:objectbox/objectbox.dart'
    if (dart.library.html) 'objectbox_stub.dart';

class ObjectBoxStore {
  static ObjectBoxStore? _instance;
  late final Store? _store;
  late final Box<dynamic>? invoiceBox;
  late final Box<dynamic>? clientBox;
  late final Box<dynamic>? businessProfileBox;
  late final Box<dynamic>? settingsBox;
  late final Box<dynamic>? rewardBox;

  ObjectBoxStore._();

  static Future<ObjectBoxStore> getInstance() async {
    if (_instance == null) {
      _instance = ObjectBoxStore._();
      await _instance!._init();
    }
    return _instance!;
  }

  Future<void> _init() async {
    // ObjectBox is not available, boxes will be null
    _store = null;
    invoiceBox = null;
    clientBox = null;
    businessProfileBox = null;
    settingsBox = null;
    rewardBox = null;
  }

  void close() {
    _store?.close();
  }
}
