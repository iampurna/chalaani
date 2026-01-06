// Stub for web platform where ObjectBox is not available
class Store {
  void close() {}
}

class Box<T> {
  List<T> getAll() => [];
  void putMany(List<T> items) {}
  void put(T item) {}
  void remove(int id) {}
  void removeAll() {}
}

class Query<T> {
  T? findFirst() => null;
  void close() {}
}

class QueryBuilder<T> {
  Query<T> build() => Query<T>();
}

Future<Store> openStore({String? directory}) async {
  throw UnsupportedError('ObjectBox is not supported on web');
}
