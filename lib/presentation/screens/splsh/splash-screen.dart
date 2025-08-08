import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_cubit.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_states.dart';
import 'package:fms/presentation/helper.dart';
import 'package:fms/presentation/listeners/conver_trip_listener.dart';
import 'package:fms/presentation/widgets/expiration_token_dialog.dart';
import 'package:fms/utilis/dialogs/message_dialog.dart';
import '../../../core/constants/app_constants.dart';
import '../on_Road/screen_helper.dart';
import '../on_Road/trip.dart';
import 'presentation/bloc/splash-bloc.dart';
import 'presentation/bloc/splash-event.dart';
import 'presentation/bloc/splash-state.dart';
import 'widgets/logo_widget.dart';

class SplashWidget extends StatefulWidget {
  /// splash screen (1)
  static const routeName = 'SplashWidget';

  const SplashWidget({super.key});

  SplashWidgetState createState() => SplashWidgetState();
}

//new
class SplashWidgetState extends State<SplashWidget> {
  double _logoWidth = 90.0;
  SplashBloc _splashBloc = SplashBloc(BaseSplashState());

  // final newVersion = NewVersion(
  //   androidId: 'com.cemex.journeyhazard',
  // );
  bool _calledOnce = false;
  @override
  void initState() {
    _splashBloc.add(GetSplashEvent());
    super.initState();
    // checkForUpdate();
    Future.delayed(Duration(milliseconds: 50), () {
      _logoWidth = 40.0;
      setState(() {});
    });
  }

  @override
  void dispose() {
    _splashBloc.close();
    super.dispose();
  }

  // Future<void> checkForUpdate() async {
  //   final status = await newVersion.getVersionStatus().then((value) {
  //     if (value != null && value?.canUpdate) {
  //       newVersion.showUpdateDialog(
  //         context: context,
  //         dialogTitle: "Update",
  //         versionStatus: value,
  //         dialogText:
  //             "Hazar recommends that you update to the latest version. You can keep using this app while downloading the update.",
  //         dismissAction: () => _splashBloc.add(GetSplashEvent()),
  //       );
  //     }
  //   }, onError: (err) {
  //     print(err);
  //   });
  //   _splashBloc.add(GetSplashEvent());
  // }

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    ScreensHelper(context);
    return Scaffold(
      body: Stack(
        children: <Widget>[
          DecoratedBox(
            decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(AppConstants.SHHNATY_BACK_GROUND),
                  fit: BoxFit.cover),
            ),
            child: Container(
              child: Center(
                  child: AnimatedContainer(
                width: ScreensHelper.fromWidth(_logoWidth),
                height: ScreensHelper.fromHeight(60),
                curve: Curves.bounceOut,
                duration: Duration(milliseconds: 1000),
                child: LogoWidget(),
              )
                  //  child: LogoWidget(width: 90.00,),
                  ),
            ),
          ),
          Positioned(
            width: ScreensHelper.width,
            height: ScreensHelper.fromHeight(0.5),
            bottom: ScreensHelper.fromHeight(4),
            child:
                BlocConsumer<ConfirmConvertTripCubit, ConfirmConvertTripStates>(
              listener: confirmConvertTripListener,
              builder: (context, state) {
                return BlocConsumer<SplashBloc, BaseSplashState>(
                  bloc: _splashBloc,
                  listener: (context, state) {
                    if (state is SplashSuccessState) {
                      if (state.goToHomePage) {
                        hideLoadingDialog(context);
                        // bool? isConverted = true;
                        bool? isConverted = state.isConverted;
                        if (isConverted == true && !_calledOnce) {
                          _calledOnce = true;
                          ConfirmConvertTripCubit.get(context)
                              .confirmConvertTrip();
                        } else {
                          Navigator.pushReplacementNamed(
                              context, TripsWidget.routeName,
                              arguments: state.userData);
                        }
                      }
                    }
                    if (state is SplashFailedState) {
                      print(AppStrings.sessionHasBeenExpired.tr());
                      print(state.message);
                      if (state.message==
                          AppStrings.sessionHasBeenExpired.tr()) {
                        showSessionExpiredDialog(
                            context: context,
                            onPressedOk: () {
                              logOut(context, false);
                            });
                      } else {
                        showMessageDialog(
                          context: context,
                          isSucceeded: false,
                          message: state.message,
                          //onPressedOk: () => Navigator.pop(context),
                        );
                      }
                    }
                  },
                  builder: (context, state) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: ScreensHelper.fromWidth(33)),
                        child: ClipRRect(
                            borderRadius: BorderRadius.circular(
                                ScreensHelper.fromWidth(10)),
                            child: LinearProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                  AppColors.darkGreen),
                            )),
                      ),
                    );
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }
}

// end new
