
import 'package:mbank_app_flutter/network/apiResponse/BeneficiaryResponseDetails.dart';
import 'package:mbank_app_flutter/ui/beneficiary/model/BeneficiaryModel.dart';

abstract class BeneficiaryEvent{


  const BeneficiaryEvent();

}

class BeneficiaryRequest extends BeneficiaryEvent{
  @override
  List<Object?> get props => [];
}

class AddBeneficiary extends BeneficiaryEvent{
  BeneficiaryResponseDetails beneficiaryDetails;

  AddBeneficiary( this.beneficiaryDetails);

  @override
  List<Object?> get props => [];

}

class DeleteBeneficiary extends BeneficiaryEvent{
  int id;
  DeleteBeneficiary(this.id);

  @override
  List<Object?> get props => [];
}
class UpdateBeneficiary extends BeneficiaryEvent{
  BeneficiaryResponseDetails beneficiaryDetails;

  UpdateBeneficiary( this.beneficiaryDetails);

  @override
  List<Object?> get props => [];

}