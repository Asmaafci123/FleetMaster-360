import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/presentation/screens/user_login/widgets/login_view_body.dart';
import '../../../core/thems/app_colors.dart';
import '../../../injection_container.dart';
import '../../../logic/user/user_cubit.dart';

class UserLoginScreen extends StatelessWidget {
  final bool isAdmin;
  static const routeName = 'AdminLoginScreen';

  const UserLoginScreen({super.key, required this.isAdmin});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<UserCubit>(),
      child:Scaffold(
        backgroundColor: AppColors.backgroundColor,
        body:  LoginViewBody(isAdmin:isAdmin ,),
      )
    );
  }
}
