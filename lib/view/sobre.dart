import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sobre')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: const [
                  Icon(Icons.fastfood, size: 72, color: Colors.deepOrange),
                  SizedBox(height: 8),
                  Text(
                    'Ki Delícia',
                    style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepOrange),
                  ),
                  SizedBox(height: 4),
                  Text('Versão 1.0.0',
                      style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),
            const SizedBox(height: 32),

            _secao(
              icon: Icons.info_outline,
              titulo: 'Objetivo',
              conteudo:
                  'O Ki Delícia é um aplicativo de delivery desenvolvido para facilitar o '
                  'processo de pedidos de pizzas e bebidas, permitindo que os clientes '
                  'visualizem o cardápio, adicionem itens ao carrinho e finalizem pedidos '
                  'de forma prática e rápida.',
            ),

            const SizedBox(height: 20),

            _secao(
              icon: Icons.group_outlined,
              titulo: 'Equipe de Desenvolvimento',
              conteudo:
                  '• Victor Hugo Bragantin\n• Victor Hugo Medeiros\n• Yuri Guioto',
            ),

            const SizedBox(height: 20),

            _secao(
              icon: Icons.school_outlined,
              titulo: 'Informações Acadêmicas',
              conteudo:
                  'Disciplina: DESENVOLVIMENTO MOBILE\nInstituição: Unaerp\nProfessor: Rodrigo de Oliveira Plotze',
            ),
          ],
        ),
      ),
    );
  }

  Widget _secao({
    required IconData icon,
    required String titulo,
    required String conteudo,
  }) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.deepOrange, size: 20),
                const SizedBox(width: 8),
                Text(titulo,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 15)),
              ],
            ),
            const SizedBox(height: 10),
            Text(conteudo,
                style: const TextStyle(fontSize: 14, height: 1.6)),
          ],
        ),
      ),
    );
  }
}
