import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';

class UserController with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<User> _users = [];
  int _currentPage = 1;
  int _totalPages = 1;
  bool _isLoading = false;
  String? _errorMessage;

  List<User> get users => _users;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasMore => _currentPage < _totalPages;

  Future<void> fetchUsers({bool loadMore = false}) async {
    if (_isLoading) return;
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      if (!loadMore) {
        _users = [];
        _currentPage = 1;
      }

      final response = await _apiService.getUsers(_currentPage);
      _users.addAll(response.data);
      _totalPages = response.totalPages;
      _currentPage++;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
