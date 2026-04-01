import 'package:flutter/material.dart';
import '../models/domain_model.dart';
import '../services/api_service.dart';

class DomainViewModel extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  DomainModel? domainInfo;
  bool isLoading = false;
  String? errorMessage;

  Future<void> searchDomain(String domain) async {
    if (domain.isEmpty) {
      errorMessage = "Por favor, digite um domínio.";
      notifyListeners();
      return;
    }

    if (!domain.contains('.br')) {
      errorMessage = "O domínio deve terminar com .br (Ex: site.com.br)";
      notifyListeners();
      return;
    }

    isLoading = true;
    errorMessage = null;
    domainInfo = null;
    notifyListeners();

    try {
      domainInfo = await _apiService.fetchDomainInfo(domain);
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}