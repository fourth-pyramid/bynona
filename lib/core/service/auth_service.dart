import 'package:flutter/foundation.dart';
import '../../../features/auth/model/user_model.dart';
import 'cache_helper.dart';
import 'dio_helper.dart';

class AuthService extends ChangeNotifier {
  AuthService() {
    _initialize();
  }

  String? _token;
  UserModel? _user;
  bool _isLoggedIn = false;

  bool get isLoggedIn => _isLoggedIn;

  String? get token => _token;

  UserModel? get user => _user;

  void _initialize() {
    _token = CacheHelper.getToken();
    _user = CacheHelper.getUser();
    _isLoggedIn = _token != null && _token!.isNotEmpty;
  }

  Future<void> login(String token, UserModel user) async {
    _token = token;
    _user = user;
    _isLoggedIn = true;

    await CacheHelper.saveToken(token);
    await CacheHelper.saveUser(user);

    notifyListeners();
  }

  Future<void> updateToken(String newToken) async {
    _token = newToken;
    _isLoggedIn = true;

    await CacheHelper.saveToken(newToken);

    notifyListeners();
  }

  Future<void> updateUser(UserModel user) async {
    _user = user;

    await CacheHelper.saveUser(user);

    notifyListeners();
  }

  Future<void> logout() async {
    _token = null;
    _user = null;
    _isLoggedIn = false;

    await CacheHelper.clearAll();
    DioHelper.setToken('');
    notifyListeners();
  }

  void refresh() {
    _initialize();
    notifyListeners();
  }
}
