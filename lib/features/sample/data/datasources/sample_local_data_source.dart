import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/sample_model.dart';
import '../../../../core/constants/storage_keys.dart';

abstract class SampleLocalDataSource {
  Future<List<SampleModel>> getCachedSampleData();
  Future<void> cacheSampleData(List<SampleModel> models);
}

class SampleLocalDataSourceImpl implements SampleLocalDataSource {
  final SharedPreferences _sharedPreferences;

  SampleLocalDataSourceImpl({required SharedPreferences sharedPreferences}) : _sharedPreferences = sharedPreferences;

  @override
  Future<List<SampleModel>> getCachedSampleData() async {
    final jsonString = _sharedPreferences.getString(StorageKeys.onboardingComplete);
    if (jsonString == null) {
      return [];
    }
    final List<dynamic> decoded = jsonDecode(jsonString);
    return decoded.map((e) => SampleModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  @override
  Future<void> cacheSampleData(List<SampleModel> models) async {
    final encoded = jsonEncode(models.map((e) => e.toJson()).toList());
    await _sharedPreferences.setString(StorageKeys.onboardingComplete, encoded);
  }
}