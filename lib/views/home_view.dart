import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/domain_viewmodel.dart';

class HomeView extends StatelessWidget {
  final TextEditingController _controller = TextEditingController();

  HomeView({super.key});

  Color _getStatusColor(int statusCode) {
    if (statusCode == 0 || statusCode == 1) return Colors.green;
    if (statusCode == 2) return Colors.red;
    return Colors.orange;
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<DomainViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Consulta de Domínios .BR'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Digite o domínio (ex: google.com.br)',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    FocusScope.of(context).unfocus(); // Fecha o teclado
                    viewModel.searchDomain(_controller.text.trim());
                  },
                ),
              ),
              onSubmitted: (value) {
                viewModel.searchDomain(value.trim());
              },
            ),
            const SizedBox(height: 20),
            if (viewModel.isLoading)
              const CircularProgressIndicator()
            else if (viewModel.errorMessage != null)
              Text(
                viewModel.errorMessage!,
                style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
              )
            else if (viewModel.domainInfo != null)
              Expanded(
                child: Card(
                  elevation: 4,
                  child: ListView(
                    padding: const EdgeInsets.all(16.0),
                    children: [
                      _buildInfoRow('Domínio (FQDN):', viewModel.domainInfo!.fqdn),
                      const Divider(),
                      _buildInfoRow('Código do Status:', '${viewModel.domainInfo!.statusCode}'),
                      _buildInfoRow(
                        'Status da API:',
                        viewModel.domainInfo!.status,
                      ),
                      _buildInfoRow(
                        'Interpretação:',
                        viewModel.domainInfo!.mappedStatusDescription,
                        color: _getStatusColor(viewModel.domainInfo!.statusCode),
                      ),
                      const Divider(),
                      if (viewModel.domainInfo!.expiresAt != null)
                        _buildInfoRow('Expira em:', viewModel.domainInfo!.expiresAt!),
                      if (viewModel.domainInfo!.publicationStatus != null)
                        _buildInfoRow('Publicação:', viewModel.domainInfo!.publicationStatus!),
                      if (viewModel.domainInfo!.hosts != null && viewModel.domainInfo!.hosts!.isNotEmpty) ...[
                        const Divider(),
                        const Text('Hosts:', style: TextStyle(fontWeight: FontWeight.bold)),
                        ...viewModel.domainInfo!.hosts!.map((h) => Text('- $h')),
                      ],
                      if (viewModel.domainInfo!.suggestions != null && viewModel.domainInfo!.suggestions!.isNotEmpty) ...[
                        const Divider(),
                        const Text('Sugestões:', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                        ...viewModel.domainInfo!.suggestions!.map((s) => Text('- $s')),
                      ],
                      if (viewModel.domainInfo!.reasons != null && viewModel.domainInfo!.reasons!.isNotEmpty) ...[
                        const Divider(),
                        const Text('Motivos (Indisponibilidade):', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
                        ...viewModel.domainInfo!.reasons!.map((r) => Text('- $r')),
                      ],
                    ],
                  ),
                ),
              )
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 2, child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold))),
          Expanded(flex: 3, child: Text(value, style: TextStyle(color: color, fontWeight: color != null ? FontWeight.bold : FontWeight.normal))),
        ],
      ),
    );
  }
}