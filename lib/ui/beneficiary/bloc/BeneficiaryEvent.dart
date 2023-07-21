
abstract class BeneficiaryEvent{

  const BeneficiaryEvent();

}

class BeneficiaryRequest extends BeneficiaryEvent{
  @override
  List<Object?> get props => [];
}

class AddBeneficiary extends BeneficiaryEvent{
  @override
  List<Object?> get props => [];

}
class UpdateBeneficiary extends BeneficiaryEvent{
  @override
  List<Object?> get props => [];

}
class DeleteBeneficiary extends BeneficiaryEvent{

}