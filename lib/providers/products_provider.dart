import 'package:app_demo/models/products.dart';
import 'package:app_demo/repositories/product_repository.dart';
import 'package:flutter/material.dart';

class ProductProvider with ChangeNotifier {
  final ProductRepository _productRepository = ProductRepository();
  List<Product> _products = [];
  Product? _product;
  bool _isLoading = false;
  bool _isLoadingMore = false;
  String? _error;
  int _currentPage = 0;
  bool _hasMore = true;
  final int _limit = 10;

  List<Product> get products => _products;
  Product? get product => _product;
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  String? get error => _error;
  bool get hasMore => _hasMore;

  Future<void> loadProducts() async {
    _isLoading = true;
    _error = null;
    _currentPage = 0;
    _hasMore = true;
    notifyListeners();

    try {
      final newProducts = await _productRepository.getProducts(limit: _limit, skip: 0);
      _products = newProducts;
      _hasMore = newProducts.length == _limit;
      _error = null;
    } catch (e) {
      _error = e.toString();
      _products = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  Future<void> loadMoreProducts() async {
    if (_isLoadingMore || !_hasMore) return;
    
    _isLoadingMore = true;
    _error = null;
    notifyListeners();

    try {
      final nextPage = _currentPage + 1;
      final skip = nextPage * _limit;
      
      final newProducts = await _productRepository.getProducts(
        limit: _limit, 
        skip: skip
      );
      
      _products.addAll(newProducts);
      _hasMore = newProducts.length == _limit;
      _currentPage = nextPage;
      _error = null;
    } catch (e) {
      _error = e.toString();
      _hasMore = false;
    } finally {
      _isLoadingMore = false;
      notifyListeners();
    }
  }
  
  // Agregar usuario
  Future<void> addProduct(Product product) async {
    _isLoading = true;
    notifyListeners();

    try {
      final newProduct = await _productRepository.createProduct(product);
      _products.add(newProduct);
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getProductById(String id) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _product = await _productRepository.getProductById(id);
      _error = null;
    } catch (e) {
      _error = e.toString();
      _products = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void resetPagination() {
    _currentPage = 0;
    _hasMore = true;
    _isLoadingMore = false;
  }
}
