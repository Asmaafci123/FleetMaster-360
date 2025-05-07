import 'package:flutter/material.dart';
class StyleCard extends StatelessWidget {
  final Widget child;
  const StyleCard({super.key,required this.child});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey.shade50,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade300),
      ),
      elevation: 0,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: child,
      ),
    );
  }
}
