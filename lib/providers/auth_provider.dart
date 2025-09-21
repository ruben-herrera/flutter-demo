import 'package:app_demo/models/auth.dart';
import 'package:app_demo/repositories/auth_repository.dart';
import 'package:flutter/material.dart';

class AuthProvider with ChangeNotifier {
  final AuthRepository _authRepository = AuthRepository();

  AuthData? _authData;
  bool _isLoading = false;
  String? _error;

  AuthData? get authData => _authData;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> authLogin(AuthRequest request) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _authData = await _authRepository.login(request);
    } catch (e) {
      _error = e.toString();
      _authData = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
