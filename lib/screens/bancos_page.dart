import 'package:flutter/material.dart';
import 'pagina_base.dart';

class BancosPage extends StatelessWidget {
  const BancosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PaginaBase(
      titulo: 'Bancos',
      body: Column(
        children: [
          _bancoCard('Banco do Brasil', 'Ag: 1234-5 | Cc: 67890-1'),
          _bancoCard('Nubank', 'Ag: 0001 | Cc: 12345678-9'),
          _bancoCard('Itaú', 'Ag: 4321 | Cc: 98765-4'),
        ],
      ),
    );
  }

  Widget _bancoCard(String banco, String dados) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(Icons.account_balance, color: PaginaBase.primaryBlue),
        title: Text(banco, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(dados),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
