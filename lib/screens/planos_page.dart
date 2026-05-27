import 'package:flutter/material.dart';
import 'pagina_base.dart';

class PlanosPage extends StatelessWidget {
  const PlanosPage({super.key});

  void _abrirPagamento(BuildContext context, String plano, double valor) {
    Navigator.pushNamed(
      context,
      '/pagamento',
      arguments: {'plano': plano, 'valor': valor},
    );
  }

  @override
  Widget build(BuildContext context) {
    return PaginaBase(
      titulo: 'Planos',
      body: Column(

        children: [
          _planoCard(
            context: context,
            nome: 'Básico',
            preco: 'R\$ 9,90',
            periodo: '/mês',
            descricao: 'Até 20 senhas salvas\nBackup manual\nSuporte por e-mail',
            cor: Colors.grey.shade100,
            destaque: false,
            onTap: () => _abrirPagamento(context, 'Básico', 9.90),
          ),
          const SizedBox(height: 20),
          _planoCard(
            context: context,
            nome: 'Premium',
            preco: 'R\$ 29,90',
            periodo: '/mês',
            descricao:
                'Senhas ilimitadas\nBackup automático\nSuporte prioritário\nCofre avançado',
            cor: PaginaBase.primaryBlue.withOpacity(0.1),
            destaque: true,
            onTap: () => _abrirPagamento(context, 'Premium', 29.90),
          ),
        ],
      ),
    );
  }

  Widget _planoCard({
    required BuildContext context,
    required String nome,
    required String preco,
    required String periodo,
    required String descricao,
    required Color cor,
    required bool destaque,
    required VoidCallback onTap,
  }) {
    return Card(
      color: cor,
      elevation: destaque ? 4 : 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: destaque
            ? const BorderSide(color: PaginaBase.primaryBlue, width: 2)
            : BorderSide.none,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (destaque)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: PaginaBase.primaryBlue,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'MAIS POPULAR',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              if (destaque) const SizedBox(height: 8),
              Text(
                nome,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: PaginaBase.primaryBlue,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    preco,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    periodo,
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(descricao),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: PaginaBase.primaryBlue,
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(45),
                  ),
                  child: Text('Assinar $nome'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
