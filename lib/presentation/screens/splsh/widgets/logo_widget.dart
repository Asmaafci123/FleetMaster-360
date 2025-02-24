import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';

class LogoWidget extends StatelessWidget {
  final double? width;

  const LogoWidget({ super.key, this.width});
  @override
  Widget  build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppConstants.SHHNATY_LOGO),
          fit: BoxFit.contain,
         // colorFilter: new ColorFilter.mode(Colors.black.withOpacity(0.3), BlendMode.darken),
        ),
      ),
    );
  }
}
