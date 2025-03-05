import 'package:flutter/material.dart';

class TripInfoDivider extends StatelessWidget {
  final Color color;
  const TripInfoDivider({super.key,required this.color});

  @override
  Widget build(BuildContext context) {
    return  Container(
      color: color,
      height: 20,
      width: 1,
    );
  }
}
