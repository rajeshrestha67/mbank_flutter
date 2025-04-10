import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/productAndServices/widget/loanView.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/productAndServices/widget/productView.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/productAndServices/widget/serviceView.dart';

class ProductAndServicesView extends StatelessWidget {
  const ProductAndServicesView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 0,
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Product and Services'),
          bottom: const TabBar(
            tabs: <Widget>[
              Tab(
                text: "Product",
              ),
              Tab(
                text: "Loan",
              ),
              Tab(
                text: "Service",
              ),
            ],
          ),
        ),
        body: const TabBarView(
          children: <Widget>[
            ProductView(),
            LoanView(),
            ServiceView(),
          ],
        ),
      ),
    );
  }
}
