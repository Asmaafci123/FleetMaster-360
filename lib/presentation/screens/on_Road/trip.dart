import 'dart:ui';
import 'package:animate_do/animate_do.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/data_sources/local_data_source.dart';
import '../../../logic/on_road/on_road_cubit.dart';
import '../../../logic/on_road/on_road_state.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_drawer.dart';

class TripsWidget extends StatefulWidget {
  static const routeName = 'TripsWidget';

  const TripsWidget({super.key});

  @override
  TripsWidgetState createState() => TripsWidgetState();
}

class TripsWidgetState extends State<TripsWidget>with SingleTickerProviderStateMixin  {
  GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;
  late AnimationController _flashController;
  @override
    void initState() {
      final localDataSource = LocalDataSourceImpl();
      final data = localDataSource.getStopStartTime();
      AppConstants.stopModel = data;
      if (AppConstants.stopModel != null) {
        if(AppConstants.stopModel!.type=="Ban")
          {
            OnRoadCubit.get(context).changeBodyIndex(3);
            OnRoadCubit.get(context).toggleStopBar(true);
          }
        else
          {
            OnRoadCubit.get(context).changeBodyIndex(1);
            OnRoadCubit.get(context).toggleStopBar(true);
          }
        OnRoadCubit.get(context).startMaintenanceTimer();
      }
      _shakeController = AnimationController(
        duration: Duration(milliseconds: 400),
        vsync: this,
      );

      _shakeAnimation = Tween<double>(begin: 0, end: 8).chain(CurveTween(curve: Curves.elasticIn)).animate(_shakeController)
        ..addStatusListener((status) {
          if (status == AnimationStatus.completed) {
            _shakeController.reset();
          }
        });
      super.initState();
    }
  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OnRoadCubit, OnRoadStates>(
      listener: (context, state) {
        if(state is ChangeBodyIndexSuccess)
            {

            }
      },
      builder: (context, state) {
        bool hasStopModel = AppConstants.stopModel != null;
        return  SafeArea(
          child: Stack(
            children: [
              Scaffold(
                  backgroundColor: Colors.white,
                  drawer: CustomDrawer(),
                  appBar: CustomAppBar(
                      title:AppConstants.plant!=null?"عودة لأسمنت أسيوط"
                     : "جارى النقل",
                      onMenuPressed: () {}, onNotificationPressed: () {}),
                  body: OnRoadCubit.get(context)
                      .screens[OnRoadCubit.get(context).bodyIndex],
                  bottomNavigationBar: AnimatedBuilder(
                    animation: _shakeAnimation,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(_shakeAnimation.value, 0),
                        child: child,
                      );
                    },
                    child: CurvedNavigationBar(
                      key: _bottomNavigationKey,
                      backgroundColor: Color(0xFFF6F6F6),
                      height: 60,
                      color: Colors.white,
                      items: <Widget>[
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.local_gas_station,
                                  size: OnRoadCubit.get(context). bodyIndex == 0
                                      ? 40
                                      : 30,
                                  color: OnRoadCubit.get(context). bodyIndex == 0
                                      ? AppColors.redColor
                                      : Colors.black),
                              Text(
                                "بنزين",
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: "Almarai"),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.build,
                                  size: OnRoadCubit.get(context). bodyIndex== 1
                                      ? 40
                                      : 30,
                                  color: OnRoadCubit.get(context). bodyIndex== 1
                                      ? AppColors.redColor
                                      : Colors.black),
                              Text(
                                "عطل",
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: "Almarai"),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.route,
                                  size: OnRoadCubit.get(context). bodyIndex== 2
                                      ? 40
                                      : 30,
                                  color: OnRoadCubit.get(context). bodyIndex== 2
                                      ? AppColors.redColor
                                      : Colors.black),
                              Text(
                                "الخريطة",
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: "Almarai"),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.block,
                                  size: OnRoadCubit.get(context). bodyIndex == 3
                                      ? 40
                                      : 30,
                                  color: OnRoadCubit.get(context). bodyIndex== 3
                                      ? AppColors.redColor
                                      : Colors.black),
                              Text(
                                "توقف",
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: "Almarai"),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                      index: OnRoadCubit.get(context). bodyIndex,
                      onTap: (index) async {
                        if(AppConstants.stopModel==null)
                          {
                            if (index == 0) {
                              await OnRoadCubit.get(context).getFuelData();
                            } else if (index == 1) {
                              await OnRoadCubit.get(context).getMaintenanceData();
                            } else if (index == 3) {
                              await OnRoadCubit.get(context).getStopOptions();
                            }
                            OnRoadCubit.get(context).changeBodyIndex(index);
                          }
                        else {
                          // _shakeController.forward();
                          // ScaffoldMessenger.of(context).showSnackBar(
                          //   SnackBar(content: Text("لا يمكن التنقل أثناء التوقف",style: TextStyle(
                          //       fontSize: 16.sp,
                          //       fontWeight:
                          //       FontWeight.w600,
                          //       color: Colors.white,
                          //       fontFamily:
                          //       "Almarai"),)),
                          // );
                          return;
                        }
                      },
                    ),
                  )),
              if (hasStopModel)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: GestureDetector(
                    onTap: () {
                   //   _shakeController.forward();
                      _flashController.forward(from: 0);
                    },
                    child: Material(
                      color: Colors.transparent,
                      child: Flash(
                        duration: Duration(milliseconds: 1000),
                        manualTrigger: true,
                        controller: (controller) => _flashController = controller,
                        child: Container(
                          height: 60.h,
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.7),
                            border: Border(
                              top: BorderSide.none,
                            ),
                          ),
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.lock, color: Colors.white),
                                SizedBox(width: 8.w),
                                Text(
                                  "لا يمكن التنقل أثناء التوقف",
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                    fontFamily: "Almarai",
                                    decoration: TextDecoration.none, // عشان نتأكد مفيش خطوط تحت
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
