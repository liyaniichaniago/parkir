import 'package:flutter/material.dart';

class IconTextCard extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onTap;

  const IconTextCard(
      {Key? key, required this.icon, required this.text, required this.onTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        child: Center(
          child: Card(
            color: Colors.grey[200],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
              side: const BorderSide(color: Colors.transparent, width: 1),
            ),
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Icon(icon),
                  const SizedBox(width: 16),
                  Text(text),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
