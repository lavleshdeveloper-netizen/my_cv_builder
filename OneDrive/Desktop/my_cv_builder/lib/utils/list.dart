import 'package:flutter/material.dart';

class Itemlist extends StatelessWidget {
  final String listName;
  final IconData icon;
  final VoidCallback onpressed;

  const Itemlist({
    super.key,
    required this.listName,
    required this.icon,
    required this.onpressed,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onpressed,
      title: Text(listName),
      leading: Icon(icon),
      trailing: Icon(Icons.navigate_next),
    );
  }
}
