
import 'package:mbank_app_flutter/network/apiResponse/BeneficiaryResponseDetails.dart';

abstract class BeneficiaryEvent{


  const BeneficiaryEvent();

}

class BeneficiaryFetchEvent extends BeneficiaryEvent{
  @override
  List<Object?> get props => [];
}

class AddBeneficiary extends BeneficiaryEvent{
  BeneficiaryDetails beneficiaryDetails;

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
  BeneficiaryDetails beneficiaryDetails;

  UpdateBeneficiary( this.beneficiaryDetails);

  @override
  List<Object?> get props => [];

}

class BeneficiaryListSearch extends BeneficiaryEvent {
  final String searchText;
  BeneficiaryListSearch({required this.searchText});
}