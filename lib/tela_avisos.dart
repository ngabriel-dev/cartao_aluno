import 'package:flutter/material.dart';

class TelaAvisos extends StatelessWidget {
  const TelaAvisos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Avisos'),
      ),
      body: ListView(
        children: const [
          Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              leading: Icon(Icons.notifications),
              title: Text('Entrega do Projeto Flutter'),
              subtitle: Text('Prazo: próxima semana'),
            ),
          ),
          Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              leading: Icon(Icons.calendar_month),
              title: Text('Apresentação Final'),
              subtitle: Text('Data: Sexta-feira'),
            ),
          ),
        ],
      ),
    );
  }
}