import 'package:dio/dio.dart';
import '../models/domain_model.dart';

class ApiService {
  final Dio _dio = Dio();

  Future<DomainModel> fetchDomainInfo(String domain) async {
    try {
      final response = await _dio.get('https://brasilapi.com.br/api/registrobr/v1/$domain');
      return DomainModel.fromJson(response.data);
    } on DioException catch (e) {
      if (e.response != null && e.response?.statusCode == 400) {
        return DomainModel.fromJson(e.response!.data);
      }
      throw Exception('Erro de conexão ou falha na API.');
    }
  }
}