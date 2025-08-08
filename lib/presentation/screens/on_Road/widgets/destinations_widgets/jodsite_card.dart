import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_cubit.dart';
import 'package:fms/logic/on_road/on_road_cubit.dart';
import 'package:fms/logic/on_road/on_road_state.dart';
import 'package:fms/logic/take5/take5_cubit.dart';
import 'package:fms/logic/take5/take5_state.dart';
import 'package:fms/presentation/helper.dart';
import 'package:fms/presentation/screens/on_Road/widgets/destinations_widgets/custom_closest_tag.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';
import 'package:fms/utilis/dialogs/message_dialog.dart';
import 'package:geolocator/geolocator.dart';
import '../../../../../data/models/location_model/location_model.dart';
import '../../../take5/Step1/take5_step1.dart';
import 'custom_jobsite_card.dart';
import 'delivered_overlay.dart';

class JobSiteInfo extends StatefulWidget {
  final bool view;
  final LocationModel locationModel;
  final bool closest;
  const JobSiteInfo({
    super.key,
    required this.locationModel,
    required this.view,
    required this.closest,
  });

  @override
  State<JobSiteInfo> createState() => _JobSiteInfoState();
}

class _JobSiteInfoState extends State<JobSiteInfo> {
  bool _calledOnce = false;
  late double receivedQty;
  late double remainQty;

  @override
  void initState() {
    super.initState();
    remainQty = widget.locationModel.remainqty ?? 0;
    receivedQty = (widget.locationModel.qty ?? 0) - remainQty;
  }

  Future<void> _handleTap(BuildContext context) async {
    if (widget.view) return;

    final permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      final newPermission = await Geolocator.requestPermission();
      if (newPermission == LocationPermission.denied) {
        print("Location permission denied.");
        return;
      }
    }

    if (widget.locationModel.locationStatus == false) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(
          "تم استهلاك الكمية بالكامل ولا توجد كمية متبقية.",
          style: TextStyles.font18Medium(context).copyWith(color: Colors.white),
        ),
        backgroundColor: Colors.orange,
      ));
      return;
    }

    Take5Cubit.get(context).saveSelectedLocation(widget.locationModel);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OnRoadCubit, OnRoadStates>(
      listener: (context, state) {
        if (state is SendArrivalDataLoading) {
          loadingAlertDialog(context);
        }
        if (state is SendArrivalDataFail) {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }
          if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
            showMessageDialog(
                context: context,
                isSucceeded: false,
                message: state.message,
                onPressedOk: () {
                  logOut(context, false);
                });
          } else {
            showMessageDialog(
              context: context,
              isSucceeded: false,
              message: state.message,
            );
          }
        }
        if (state is SendArrivalDataSuccess) {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }
          // bool? isConverted = true;
          bool? isConverted = state.isConverted;
          if (isConverted == true && !_calledOnce) {
            _calledOnce = true;
            ConfirmConvertTripCubit.get(context).confirmConvertTrip();
          } else {
            if(state.isAutomatic==false) {
              Take5Cubit.get(context).saveStartTimeStep1();
            }
          }
        }
      },
      builder: (context, state) {
        return BlocConsumer<Take5Cubit, Take5States>(
          listener: (context, state) {
            if (state is SaveStep1StartTimeSuccess) {
              Navigator.pushNamedAndRemoveUntil(
                context,
                Take5Step1Screen.routeName,
                (Route<dynamic> route) => false,
              );
            }
            if (state is SaveSelectedLocationSuccess) {
              OnRoadCubit.get(context)
                  .sendArrivalData(widget.locationModel.tripLocationId ?? 0,false);
            }
          },
          builder: (context, state) {
            return GestureDetector(
              onTap: () => _handleTap(context),
              child: Stack(
                children: [
                  CustomJobSiteCard(
                    locationModel: widget.locationModel,
                    closest: widget.closest,
                    view:widget.view,
                    remainQty: remainQty,
                    receivedQty:receivedQty,),
                  if (widget.closest) const CustomClosestTag(),
                  if (widget.locationModel.locationStatus == false)
                    const DeliveredOverlay(),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
