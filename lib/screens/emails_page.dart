import 'package:flutter/material.dart';
import 'pagina_base.dart';

class EmailsPage extends StatelessWidget {
  const EmailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PaginaBase(
      titulo: 'E-mails',
      body: Column(
        children: [
          _emailCard('Pessoal', 'meuemail@gmail.com'),
          _emailCard('Trabalho', 'nome@empresa.com.br'),
          _emailCard('Universidade', 'aluno@faculdade.edu'),
        ],
      ),
    );
  }

  Widget _emailCard(String tipo, String email) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(Icons.email, color: PaginaBase.primaryBlue),
        title: Text(tipo, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(email),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
