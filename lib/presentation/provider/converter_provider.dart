import 'package:flutter/cupertino.dart';
import 'package:unit_converter/core/app_strings.dart';
import 'package:unit_converter/data/model/unit_category_model.dart';
import 'package:unit_converter/domain/entities/unit_category.dart';

class ConverterProvider extends ChangeNotifier{
  final List<UnitCategory> _categories= UnitCategoryModel.allCategories;
  int _selecteCategoryIndex = 0;
  String _fromUnit = '';
  String _toUnit = '';
  String _inputText = '';

  List<UnitCategory> get categories=> _categories;
  int get selectedCategoryIndex => _selecteCategoryIndex;
  String get fromUnit => _fromUnit;
  String get toUnit => _toUnit;
  String get inputText => _inputText;

  List<String> get fromUnits => _categories[_selecteCategoryIndex].units;
  List<String> get toUnits => _categories[_selecteCategoryIndex].units;
  List<String> get _currentUnits => _categories[_selecteCategoryIndex].units;
  List<String> get currentUnits => _currentUnits;

  // kon category te tap korsi ba choose korsi
  void selectCategory(int index){
    _selecteCategoryIndex = index;
    _fromUnit = _currentUnits[0];
    _toUnit = _currentUnits[1];
    notifyListeners();
  }

  ConverterProvider(){
    _fromUnit = _currentUnits[0];
    _toUnit = _currentUnits[1];
  }

  // text filed a update text er jonno
  void updateInput(String value){
    _inputText = value;
    notifyListeners();
  }

  // from theke to data convert hobe seita
  void updateFromUnit(String unit){
    _fromUnit = unit;
    notifyListeners();
  }

  void updateToUnit(String unit){
    _toUnit = unit;
    notifyListeners();
  }

  // swap korte parbo duita unit ke
  void swapUnits(){
    final temp = _fromUnit;
    _fromUnit = _toUnit;
    _toUnit = temp;
    notifyListeners();
  }

  // result formate akare dekhate
  String _formate(double value){
    if (value == value.roundToDouble()){
      return value.toStringAsFixed(0);
    }else{
      return value.toStringAsFixed(2);
    }
  }

  String get result{
    final double? inputValue = double.tryParse(_inputText);
    if(inputValue == null){
      return AppStrings.resultHint;
    }

    final double convertValue = UnitCategoryModel.convert(
      value: inputValue,
      fromUnit: _fromUnit,
      toUnit: _toUnit,
      categoryName: _categories[_selecteCategoryIndex].name,
    );
    return _formate(convertValue);
  }
}