import '../../../../core/network/base_remote_data_source.dart';
import '../../../../core/network/dio_client.dart';
import '../models/sample_model.dart';

abstract class SampleRemoteDataSource {
  Future<List<SampleModel>> getSampleData();
  Future<SampleModel> getSampleDetail(String id);
}

class SampleRemoteDataSourceImpl extends BaseRemoteDataSource implements SampleRemoteDataSource {
  final DioClient _dioClient;

  SampleRemoteDataSourceImpl({required DioClient dioClient}) : _dioClient = dioClient;

  @override
  Future<List<SampleModel>> getSampleData() async {
    final response = await _dioClient.dio.get('/sample');
    return (response.data as List).map((e) => SampleModel.fromJson(e)).toList();
  }

  @override
  Future<SampleModel> getSampleDetail(String id) async {
    final response = await _dioClient.dio.get('/sample/$id');
    return SampleModel.fromJson(response.data);
  }
}