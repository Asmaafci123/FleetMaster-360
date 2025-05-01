import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../precheck_question_model/preCheck_question_model.dart';
import '../trip_model/trip_model.dart';
import '../user_model/user_model.dart';
part 'cash_payment_method_model.freezed.dart';
part 'cash_payment_method_model.g.dart';

@HiveType(typeId: 73)
@freezed
class CashPaymentMethodModel with _$CashPaymentMethodModel{
  factory CashPaymentMethodModel({
    @HiveField(0) required final String? id,
    @HiveField(1)
    required final String? name,
    @HiveField(2)
    required final String? icon,
  }) = _CashPaymentMethodModel;
  factory  CashPaymentMethodModel.fromJson(Map<String, dynamic> json) => _$CashPaymentMethodModelFromJson(json);
}