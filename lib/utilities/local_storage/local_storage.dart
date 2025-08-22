import 'package:get_storage/get_storage.dart';

class TLocalStorage {
  static final TLocalStorage_instance = TLocalStorage._internal();

  factory TLocalStorage() {
    return TLocalStorage_instance;
  }

  TLocalStorage._internal();
  final _storage = GetStorage();
  //genric method to save data
  Future<void> savedata<T>(String key, T value) async {
    await _storage.write(key, value);
  }

  //genric method to read data
  T? readdata<T>(String key) {
    return _storage.read<T>(key);
  }

  //genric method to remove dataaaaaa
  Future<void> removedata(String key) async {
    await _storage.remove(key);
  }

  Future<void> clearall() async {
    await _storage.erase();
  }
}
