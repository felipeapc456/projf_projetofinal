import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'pagina_base.dart';

class PagamentoPage extends StatelessWidget {
  const PagamentoPage({
    super.key,
    required this.nomePlano,
    required this.valor,
  });

  final String nomePlano;
  final double valor;

  @override
  Widget build(BuildContext context) {
    final valorFormatado = valor.toStringAsFixed(2).replaceAll('.', ',');

    return PaginaBase(
      titulo: 'Pagamento',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            color: PaginaBase.primaryBlue.withOpacity(0.1),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Plano $nomePlano',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: PaginaBase.primaryBlue,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Total: R\$ $valorFormatado',
                    style: const TextStyle(fontSize: 18),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Dados do cartão',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          TextField(
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(16),
            ],
            decoration: InputDecoration(
              labelText: 'Número do cartão',
              prefixIcon: const Icon(Icons.credit_card),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
          const SizedBox(height: 15),
          TextField(
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(
              labelText: 'Nome no cartão',
              prefixIcon: const Icon(Icons.person),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: TextField(
                  keyboardType: TextInputType.datetime,
                  decoration: InputDecoration(
                    labelText: 'Validade (MM/AA)',
                    prefixIcon: const Icon(Icons.calendar_today),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  obscureText: true,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(4),
                  ],
                  decoration: InputDecoration(
                    labelText: 'CVV',
                    prefixIcon: const Icon(Icons.lock),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
         ElevatedButton(
           onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
              context,
              '/inicio',
              (route) => false,
         );
        },
            style: ElevatedButton.styleFrom(
              backgroundColor: PaginaBase.primaryBlue,
              foregroundColor: Colors.white,
              minimumSize: const Size.fromHeight(50),
            ),
        child: Text('Pagar R\$ $valorFormatado'),
          ),
        ],
      ),
    );
  }
}
