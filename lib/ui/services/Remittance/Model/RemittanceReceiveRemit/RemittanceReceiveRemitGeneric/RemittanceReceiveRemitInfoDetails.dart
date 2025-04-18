class RemittanceReceiveRemitInfoDetails {
  RemittanceReceiveRemitInfoDetails({
      this.code, 
      this.state, 
      this.refno, 
      this.agentsessionid, 
      this.sendagent, 
      this.sendername, 
      this.senderaddress, 
      this.sendermobile, 
      this.sendercity, 
      this.sendercountry, 
      this.receivername, 
      this.receiveraddress, 
      this.receivermobile, 
      this.receivercity, 
      this.receivercountry, 
      this.receiveridtype, 
      this.receiveridnumber, 
      this.payoutamt, 
      this.payoutcurrency, 
      this.paymenttype, 
      this.txndate, 
      this.paytokenid, 
      this.message, 
      this.tranno, 
      this.tranmode, 
      this.bankname, 
      this.bankbranch, 
      this.bankaccountno, 
      this.senderidtype, 
      this.senderidno, 
      this.senderidissuedate, 
      this.senderidexpirydate, 
      this.dateofbirth, 
      this.sourceoffunds, 
      this.senderoccupation, 
      this.sendernationality, 
      this.purposeofremittance, 
      this.receiverrelation,});

  RemittanceReceiveRemitInfoDetails.fromJson(dynamic json) {
    code = json['code'];
    state = json['state'];
    refno = json['refno'];
    agentsessionid = json['agentsessionid'];
    sendagent = json['sendagent'];
    sendername = json['sendername'];
    senderaddress = json['senderaddress'];
    sendermobile = json['sendermobile'];
    sendercity = json['sendercity'];
    sendercountry = json['sendercountry'];
    receivername = json['receivername'];
    receiveraddress = json['receiveraddress'];
    receivermobile = json['receivermobile'];
    receivercity = json['receivercity'];
    receivercountry = json['receivercountry'];
    receiveridtype = json['receiveridtype'];
    receiveridnumber = json['receiveridnumber'];
    payoutamt = json['payoutamt'];
    payoutcurrency = json['payoutcurrency'];
    paymenttype = json['paymenttype'];
    txndate = json['txndate'];
    paytokenid = json['paytokenid'];
    message = json['message'];
    tranno = json['tranno'];
    tranmode = json['tranmode'];
    bankname = json['bankname'];
    bankbranch = json['bankbranch'];
    bankaccountno = json['bankaccountno'];
    senderidtype = json['senderidtype'];
    senderidno = json['senderidno'];
    senderidissuedate = json['senderidissuedate'];
    senderidexpirydate = json['senderidexpirydate'];
    dateofbirth = json['dateofbirth'];
    sourceoffunds = json['sourceoffunds'];
    senderoccupation = json['senderoccupation'];
    sendernationality = json['sendernationality'];
    purposeofremittance = json['purposeofremittance'];
    receiverrelation = json['receiverrelation'];
  }
  String? code;
  dynamic state;
  String? refno;
  String? agentsessionid;
  String? sendagent;
  String? sendername;
  String? senderaddress;
  String? sendermobile;
  String? sendercity;
  String? sendercountry;
  String? receivername;
  String? receiveraddress;
  dynamic receivermobile;
  String? receivercity;
  String? receivercountry;
  dynamic receiveridtype;
  dynamic receiveridnumber;
  String? payoutamt;
  String? payoutcurrency;
  String? paymenttype;
  String? txndate;
  String? paytokenid;
  dynamic message;
  dynamic tranno;
  dynamic tranmode;
  dynamic bankname;
  dynamic bankbranch;
  dynamic bankaccountno;
  dynamic senderidtype;
  dynamic senderidno;
  dynamic senderidissuedate;
  dynamic senderidexpirydate;
  dynamic dateofbirth;
  dynamic sourceoffunds;
  dynamic senderoccupation;
  dynamic sendernationality;
  dynamic purposeofremittance;
  dynamic receiverrelation;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['code'] = code;
    map['state'] = state;
    map['refno'] = refno;
    map['agentsessionid'] = agentsessionid;
    map['sendagent'] = sendagent;
    map['sendername'] = sendername;
    map['senderaddress'] = senderaddress;
    map['sendermobile'] = sendermobile;
    map['sendercity'] = sendercity;
    map['sendercountry'] = sendercountry;
    map['receivername'] = receivername;
    map['receiveraddress'] = receiveraddress;
    map['receivermobile'] = receivermobile;
    map['receivercity'] = receivercity;
    map['receivercountry'] = receivercountry;
    map['receiveridtype'] = receiveridtype;
    map['receiveridnumber'] = receiveridnumber;
    map['payoutamt'] = payoutamt;
    map['payoutcurrency'] = payoutcurrency;
    map['paymenttype'] = paymenttype;
    map['txndate'] = txndate;
    map['paytokenid'] = paytokenid;
    map['message'] = message;
    map['tranno'] = tranno;
    map['tranmode'] = tranmode;
    map['bankname'] = bankname;
    map['bankbranch'] = bankbranch;
    map['bankaccountno'] = bankaccountno;
    map['senderidtype'] = senderidtype;
    map['senderidno'] = senderidno;
    map['senderidissuedate'] = senderidissuedate;
    map['senderidexpirydate'] = senderidexpirydate;
    map['dateofbirth'] = dateofbirth;
    map['sourceoffunds'] = sourceoffunds;
    map['senderoccupation'] = senderoccupation;
    map['sendernationality'] = sendernationality;
    map['purposeofremittance'] = purposeofremittance;
    map['receiverrelation'] = receiverrelation;
    return map;
  }

}