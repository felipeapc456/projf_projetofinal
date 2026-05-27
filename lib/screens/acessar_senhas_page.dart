import 'package:flutter/material.dart';
import 'pagina_base.dart';

class AcessarSenhasPage extends StatelessWidget {
  const AcessarSenhasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PaginaBase(
      titulo: 'Acessar Senhas',
      body: Column(
        children: [
          _senhaCard('Gmail', 'usuario@gmail.com'),
          _senhaCard('Instagram', 'meu_usuario'),
          _senhaCard('Netflix', 'conta_familia'),
        ],
      ),
    );
  }

  Widget _senhaCard(String titulo, String usuario) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(Icons.vpn_key, color: PaginaBase.primaryBlue),
        title: Text(titulo, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(usuario),
        trailing: IconButton(
          icon: const Icon(Icons.visibility),
          onPressed: () {},
        ),
      ),
    );
  }
}
