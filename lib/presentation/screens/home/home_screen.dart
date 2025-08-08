import 'package:flutter/material.dart';
import '../../widgets/custom_drawer.dart';
import 'Widgets/home_app_bar.dart';
import 'Widgets/home_view_body.dart';

class TripsScreen extends StatelessWidget {
  static const routeName = 'TripsScreen';

  const TripsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        drawer:  const CustomDrawer(isAdmin: false,),
        appBar: const CustomHomeAppBar(),
        body: HomeViewBody());
  }
}
