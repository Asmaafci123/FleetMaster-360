import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/utils/app_styles.dart';
class Destination extends StatelessWidget {
  const Destination({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.location_on_outlined,color: Colors.white,size: 24.sp,),
        SizedBox(width: 5.w,),
        AppConstants.plant==null?
        SizedBox(
          width: 200.w,
          child: FittedBox(
            child: Text(AppConstants.currentSubTrip?.toAddress??"", style:TextStyles.font18Regular(
              context,
            ).copyWith(color: Colors.white),
            overflow: TextOverflow.ellipsis,
            maxLines: 2,),
          ),
        ):
        Text(AppConstants.plant?.address??"", style:TextStyles.font18Regular(
          context,
        ).copyWith(color: Colors.white),),
      ],
    );
  }
}
