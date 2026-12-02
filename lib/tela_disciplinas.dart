import 'package:flutter/material.dart';

class TelaDisciplinas extends StatelessWidget {
  const TelaDisciplinas({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Disciplinas'),
      ),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.book),
            title: Text('Programação Mobile'),
          ),
          ListTile(
            leading: Icon(Icons.book),
            title: Text('Banco de Dados'),
          ),
          ListTile(
            leading: Icon(Icons.book),
            title: Text('Engenharia de Software'),
          ),
          ListTile(
            leading: Icon(Icons.book),
            title: Text('Estrutura de Dados'),
          ),
        ],
      ),
    );
  }
}