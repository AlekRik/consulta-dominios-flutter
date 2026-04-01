class DomainModel {
  final int statusCode;
  final String status;
  final String fqdn;
  final List<String>? hosts;
  final String? publicationStatus;
  final String? expiresAt;
  final List<String>? suggestions;
  final List<String>? reasons;

  DomainModel({
    required this.statusCode,
    required this.status,
    required this.fqdn,
    this.hosts,
    this.publicationStatus,
    this.expiresAt,
    this.suggestions,
    this.reasons,
  });

  factory DomainModel.fromJson(Map<String, dynamic> json) {
    return DomainModel(
      statusCode: json['status_code'],
      status: json['status'],
      fqdn: json['fqdn'],
      hosts: json['hosts'] != null ? List<String>.from(json['hosts']) : null,
      publicationStatus: json['publication-status'],
      expiresAt: json['expires-at'],
      suggestions: json['suggestions'] != null ? List<String>.from(json['suggestions']) : null,
      reasons: json['reasons'] != null ? List<String>.from(json['reasons']) : null,
    );
  }

  String get mappedStatusDescription {
    switch (statusCode) {
      case 0: return 'Disponível';
      case 1: return 'Disponível com tickets concorrentes';
      case 2: return 'Já registrado';
      case 3: return 'Indisponível';
      case 4: return 'Inválido';
      case 5: return 'Aguardando processo de liberação';
      case 6: return 'Em processo de liberação';
      case 7: return 'Em processo de liberação com tickets concorrentes';
      case 8: return 'Erro';
      case 9: return 'Processo competitivo de liberação';
      case 10: return 'Desconhecido';
      default: return 'Status indefinido';
    }
  }
}