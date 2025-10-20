import 'package:shared_preferences/shared_preferences.dart';

enum _SharedKeys { isNotShowAboutMessage }

class LocalDataManager {
  LocalDataManager._();
  static final _instance = LocalDataManager._();

  static LocalDataManager get instance {
    return _instance;
  }

  late SharedPreferences _prefs;

  bool _isNotShowAboutMessage = false;
  bool get isNotShowAboutMessage => _isNotShowAboutMessage;
  set isNotShowAboutMessage(bool value) {
    _prefs.setBool(_SharedKeys.isNotShowAboutMessage.name, value);
    _isNotShowAboutMessage = value;
  }

  Future<void> onInitialize() async {
    _prefs = await SharedPreferences.getInstance();

    _isNotShowAboutMessage =
        _prefs.getBool(_SharedKeys.isNotShowAboutMessage.name) ?? false;
  }
}
