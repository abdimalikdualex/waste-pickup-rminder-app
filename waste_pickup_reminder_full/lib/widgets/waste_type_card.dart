import 'package:flutter/material.dart';

class WasteTypeCard extends StatelessWidget {
  final String name;
  const WasteTypeCard({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Card(child: Padding(padding: const EdgeInsets.all(12.0), child: Text(name)));
  }
}
