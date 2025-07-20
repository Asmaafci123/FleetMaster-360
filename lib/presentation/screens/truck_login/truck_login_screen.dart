import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/injection_container.dart';
import 'package:fms/logic/truck_installations/truck_cubit.dart';
import 'package:fms/presentation/screens/truck_login/widgets/truck_login_view_body.dart';
import 'package:fms/presentation/widgets/custom_app_bar.dart';
import 'package:fms/presentation/widgets/custom_drawer.dart';


class TruckSelectionScreen extends StatelessWidget {
  static const routeName = 'TruckSelectionScreen';

  const TruckSelectionScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<TruckCubit>(),
      child: Scaffold(
          backgroundColor: Colors.white,
          drawer: const CustomDrawer(
            isAdmin: true,
          ),
          appBar: CustomAppBar(
              title: "تسجيل الشاحنة",
              onMenuPressed: () {},
              logout: true,
              onNotificationPressed: null),
          body: TruckLoginViewBody()
      )
    );
  }
}
