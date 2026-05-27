import 'package:flutter/material.dart';
import 'pagina_base.dart';

class CofrePage extends StatelessWidget {
  const CofrePage({super.key});

  @override
  Widget build(BuildContext context) {
    return PaginaBase(
      titulo: 'Cofre / Backups',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Faça backup das suas senhas na nuvem com segurança.',
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 20),
          ListTile(
            leading: const Icon(Icons.cloud_upload, color: PaginaBase.primaryBlue),
            title: const Text('Último backup'),
            subtitle: const Text('15/05/2026 às 14:30'),
            tileColor: Colors.grey.shade100,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Backup realizado com sucesso!')),
              );
            },
            icon: const Icon(Icons.backup),
            label: const Text('Fazer backup agora'),
            style: ElevatedButton.styleFrom(
              backgroundColor: PaginaBase.primaryBlue,
              foregroundColor: Colors.white,
              minimumSize: const Size.fromHeight(50),
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Restauração iniciada!')),
              );
            },
            icon: const Icon(Icons.restore),
            label: const Text('Restaurar backup'),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(50),
              foregroundColor: PaginaBase.primaryBlue,
            ),
          ),
        ],
      ),
    );
  }
}
