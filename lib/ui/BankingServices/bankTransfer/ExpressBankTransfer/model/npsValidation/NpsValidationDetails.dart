import 'NpsValidationDetailsCharge.dart';
import 'NpsValidationDetailsValidationResponse.dart';

class NpsValidationDetails {
  NpsValidationDetails({
      this.charge, 
      this.validationResponse,});

  NpsValidationDetails.fromJson(dynamic json) {
    charge = json['charge'] != null ? NpsValidationDetailsCharge.fromJson(json['charge']) : null;
    validationResponse = json['validationResponse'] != null ? NpsValidationDetailsValidationResponse.fromJson(json['validationResponse']) : null;
  }
  NpsValidationDetailsCharge? charge;
  NpsValidationDetailsValidationResponse? validationResponse;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (charge != null) {
      map['charge'] = charge?.toJson();
    }
    if (validationResponse != null) {
      map['validationResponse'] = validationResponse?.toJson();
    }
    return map;
  }

}