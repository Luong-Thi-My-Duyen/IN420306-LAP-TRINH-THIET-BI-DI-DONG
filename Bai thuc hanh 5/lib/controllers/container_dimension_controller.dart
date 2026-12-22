import 'package:flutter/foundation.dart';

class ContainerDimensionController extends ChangeNotifier {
  double _radius = 50.0;
  String? _errorText;

  double get radius => _radius;
  String? get errorText => _errorText;

  void updateRadius(String rawInput) {
    final value = double.tryParse(rawInput.trim());
    if (value == null || value < 10 || value > 200) {
      _errorText = 'Bán kính phải từ 10 đến 200 pixel';
      notifyListeners();
      return;
    }

    _radius = value;
    _errorText = null;
    notifyListeners();
  }
}