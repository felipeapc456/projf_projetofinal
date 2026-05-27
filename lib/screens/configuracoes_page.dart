import 'package:flutter/material.dart';
import 'pagina_base.dart';

class ConfiguracoesPage extends StatelessWidget {
  const ConfiguracoesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PaginaBase(
      titulo: 'Configurações',
      body: Column(
        children: [
          SwitchListTile(
            title: const Text('Notificações'),
            subtitle: const Text('Receber alertas de segurança'),
            value: true,
            activeThumbColor: PaginaBase.primaryBlue,
            onChanged: (_) {},
          ),
          SwitchListTile(
            title: const Text('Modo escuro'),
            subtitle: const Text('Alterar aparência do app'),
            value: false,
            activeThumbColor: PaginaBase.primaryBlue,
            onChanged: (_) {},
          ),
          SwitchListTile(
            title: const Text('Login com biometria'),
            subtitle: const Text('Usar digital ou rosto'),
            value: true,
            activeThumbColor: PaginaBase.primaryBlue,
            onChanged: (_) {},
          ),
        ],
      ),
    );
  }
}
