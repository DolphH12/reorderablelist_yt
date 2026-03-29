import 'package:flutter/material.dart';

class CardList extends StatelessWidget {
  const CardList({super.key, required this.item, required this.index});

  final String item;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const .symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        contentPadding: .symmetric(horizontal: 16, vertical: 8),
        title: Text(item, style: TextStyle(fontSize: 20, fontWeight: .w600)),
        subtitle: Text('Posicion actual: ${index + 1}'),
        leading: CircleAvatar(child: Text('${index + 1}')),
        trailing: const Icon(Icons.drag_handle),
      ),
    );
  }
}
