import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';

class ChooseNLoadOptionModelPojo {
  int? id;
  String? name;
  String? image;
  String? subTitle;
  String? optionType;
  String? paymentType;
  bool? isBankSelectionRequired;

  ChooseNLoadOptionModelPojo(
      {this.id, this.name, this.image, this.subTitle, this.optionType, this.paymentType, this.isBankSelectionRequired});

  static Future<List<ChooseNLoadOptionModelPojo>> getLoadFund() async {
    List<ChooseNLoadOptionModelPojo> category = [];

    // Create categories
    var category0 = ChooseNLoadOptionModelPojo(
        id: 0,
        name: "Mobile Banking",
        image: "assets/icons/ic_mobile_banking.png",
        subTitle: "You can load fund instantly from mobile banking.",
        optionType: "mbanks",
        paymentType: "mobilecheckout",
        isBankSelectionRequired: true);

    var category1 = ChooseNLoadOptionModelPojo(
        id: 1,
        name: "Internet Banking",
        image: "assets/icons/ic_internet_banking.png",
        subTitle: "You can load fund instantly from internet banking.",
        optionType: "ebanks",
        paymentType: "",
        isBankSelectionRequired: true);

    var category2 = ChooseNLoadOptionModelPojo(
        id: 2,
        name: "Load via card",
        image: "assets/icons/ic_via_card.png",
        subTitle: "You can load fund instantly from card.",
        optionType: "sct",
        paymentType: "",
        isBankSelectionRequired: false);

    var category3 = ChooseNLoadOptionModelPojo(
        id: 3,
        name: "ConnectIPS",
        image: "assets/icons/ic_connectIps.png",
        subTitle: "You can load fund instantly from connectIPS.",
        optionType: "connectIps",
        paymentType: "",
        isBankSelectionRequired: false);

    // Add categories to the list
    category.add(category0);
    category.add(category1);
    category.add(category2);

    if (await SharedPreferenceManager.getIsLoadFundConnectIPS) {
      category.add(category3);
    }

    return category;
  }
}
