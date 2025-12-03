import 'package:flutter/material.dart';
import '../model/product.dart';
import '../model/user.dart';
import '../repositories/product_repository.dart';

enum Status { initial, loading, success, error }

class ProductListProvider extends ChangeNotifier {
  final ProductRepository repository;

  final List<Product> _allProducts = [];
  List<Product> _visibleProducts = [];
  Map<String, User> _userMap = {};
  Status status = Status.initial;
  String? errorMessage;

  int _currentPage = 1;
  bool _hasMore = true;
  bool _isLoadingMore = false;

  String _searchQuery = '';
  int? _selectedUserId;

  List<Product> get products => _visibleProducts;

  bool get hasMore => _hasMore;

  bool get isLoadingMore => _isLoadingMore;

  ProductListProvider(this.repository);

  Future<void> loadInitial() async {
    status = Status.loading;
    notifyListeners();
    try {
      _userMap = await repository.getUserMap();
      _allProducts.clear();
      _currentPage = 1;
      _hasMore = true;
      await _loadPage();
      status = Status.success;
    } catch (e) {
      status = Status.error;
      errorMessage = e.toString();
    }
    notifyListeners();
  }

  Future<void> loadMore() async {
    if (!_hasMore || _isLoadingMore) return;
    _isLoadingMore = true;
    notifyListeners();

    await _loadPage();
    _isLoadingMore = false;
    notifyListeners();
  }

  Future<void> _loadPage() async {
    final newProducts = await repository.getProducts(_currentPage);
    if (newProducts.isEmpty) {
      _hasMore = false;
    } else {
      _allProducts.addAll(newProducts);
      _currentPage++;
    }
    _applyFilters();
  }

  void _applyFilters() {
    _visibleProducts =
        _allProducts.where((p) {
          final matchQuery =
              _searchQuery.isEmpty ||
              p.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              p.body.toLowerCase().contains(_searchQuery.toLowerCase());
          final matchUser = _selectedUserId == null || p.userId.toString() == _selectedUserId.toString();
          return matchQuery && matchUser;
        }).toList();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    _applyFilters();
    notifyListeners();
  }

  void setUserFilter(int? userId) {
    _selectedUserId = userId;
    _applyFilters();
    notifyListeners();
  }

  User? getUserFor(Product p) => _userMap[p.userId];
}
