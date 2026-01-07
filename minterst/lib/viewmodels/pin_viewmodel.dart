import 'package:flutter/material.dart';
import '../models/pin_model.dart';
import '../repositories/pin_repository.dart';

class PinViewModel extends ChangeNotifier {
  final PinRepository _repository = PinRepository();
  
  List<PinModel> _pins = [];
  bool _isLoading = false;
  bool _hasError = false;
  String _errorMessage = '';
  int _currentPage = 1;
  bool _hasMoreData = true;

  List<PinModel> get pins => _pins;
  bool get isLoading => _isLoading;
  bool get hasError => _hasError;
  String get errorMessage => _errorMessage;
  bool get hasMoreData => _hasMoreData;

  PinViewModel() {
    loadPins();
  }

  Future<void> loadPins() async {
    if (_isLoading) return;
    
    _isLoading = true;
    _hasError = false;
    notifyListeners();

    try {
      final newPins = await _repository.fetchPins(page: _currentPage, perPage: 20);
      
      if (newPins.isEmpty) {
        _hasMoreData = false;
      } else {
        _pins.addAll(newPins);
        _currentPage++;
      }
    } catch (e) {
      _hasError = true;
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> refreshPins() async {
    _pins.clear();
    _currentPage = 1;
    _hasMoreData = true;
    await loadPins();
  }

  Future<void> searchPins(String query) async {
    if (query.isEmpty) {
      refreshPins();
      return;
    }

    _isLoading = true;
    _hasError = false;
    _pins.clear();
    notifyListeners();

    try {
      final results = await _repository.searchPins(query);
      _pins = results;
    } catch (e) {
      _hasError = true;
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }
}