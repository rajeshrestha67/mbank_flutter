
import 'package:mbank_app_flutter/network/apiResponse/BeneficiaryResponseDetails.dart';

abstract class BeneficiaryEvent{


  const BeneficiaryEvent();

}

class BeneficiaryRequest extends BeneficiaryEvent{
  @override
  List<Object?> get props => [];
}

class AddBeneficiary extends BeneficiaryEvent{
  BeneficiaryResponseDetails beneficiaryDetails;

  AddBeneficiary({required this.beneficiaryDetails});


  @override
  List<Object?> get props => [];

}
class UpdateBeneficiary extends BeneficiaryEvent{
  @override
  List<Object?> get props => [];

}
class DeleteBeneficiary extends BeneficiaryEvent{

}