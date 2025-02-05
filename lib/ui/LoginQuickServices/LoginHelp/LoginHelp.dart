import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';

class LoginHelp extends StatefulWidget {
  final bool isFaq ;

  const LoginHelp({required this.isFaq, Key? key}):super (key: key);

  @override
  State<LoginHelp> createState() => _LoginHelpState();
}

class _LoginHelpState extends State<LoginHelp> {

  late String textData = "";
  late String titlename = "";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (widget.isFaq == true){
      titlename = "FAQ";
      textData = "<h2>mBank FAQs</h2><br><br><h2>What is Mobile "
          "Banking?</h2><br><p>Mobile banking (also known as M-Banking, SMS Banking etc.) is a term used for performing balance checks, account transactions, payments etc. via a mobile device such as a mobile /cell phone.</p><br><br><h2>Why mBank?</h2><br><p>Mobile Banking facilitates the customers for availment of banking servicesround the clock with the help of mobile telecommunication devices.Customers can access bank accounts i.e. can check account balance,transfer funds, make bill payments etc through their mobile handset.</p><br><br><h2>What are the variants offered in mobile banking? What are the services offered?</h2><br><p>Currently mobile banking is offered in 4 variants with following services:</p><p>   o Account Details</p><p>    o Account Statement</p><p>    o Bill Payments</p><p>    o Activity Inquiry</p><p>    o View Balance</p><p>    o Changing Login and Transaction Password</p><p>    o Online Mini Statement</p><p>    o Online stop cheque</p><p>    o Self transfer of funds</p><p>    o Third Party Fund Transfers</p><p>    o Top up payments</p><p>    o Cardless ATM</p><p>    o And many more</p><br><br><h2>    Can anyone else login using the application that is installed on my mobile?</h2><br><p>   The application does not allow other user to login with your credentials.</p><br><br><h2>   I get an invalid security pin error?</h2><br><p>   Please check for typing error in mPin field.</p><br><br><h2></h2><br><br><br><h2>    I get an invalid login error?</h2><br><p>    Please make sure that you have entered the login number correctly.</p><br><br><h2>    I get session expired error?</h2><br><p>   This could be an issue due to loss of connectivity to the server. Please   restart the application and try.</p><br><br><h2>    What happens if I lose my mobile device?</h2><br><p>    Please contact the concerned branch immediately to get the Mobile Banking    Service de-registered.<<br><br><h2>   I have changed my mobile number. Should I update bank?</h2><br><p>    Yes. Please contact the concerned branch.</p><br><br><h2>    What should I do when I’m trying to download a newer version of mobile app    in mobile, while older version of it is still present?</h2><br><p>    Either one of the below options should be performed if the older version of    application is still present in the mobile.</p><ul>    <li>      Delete the older app  </li></ul><p>    · An alert message saying “Do you want to keep the existing application data” with “yes and no options” message will be displayed. Please select “No” and then continue the downloading process.</p><br><br><h2>What if I get an SMS or a call while performing a transaction?</h2><br><p>User can answer the call/check the message and then continue the bankingoperation.</p><br><br><h2>What is MPIN?</h2><br><p>MPIN is a secure pin which is used to validate the user in addition to the Mobile banking password. User should provide a MPIN while downloading the client. And when the user launches the downloaded application in the mobile, user would be requested to enter the MPIN, which user provided while downloading the client. User would be able to login into the application only if he provides the correct MPIN.MPIN should have 5 characters. It should be numeric.</p><br><br><h2> How many transactions can I do in a day?</h2><br><p> There is no limit on the number of transactions in day but transaction amount per day limit is there as per RBI guidelines.</p><br><br><h2>   How many transactions can I do in a day?</h2><br><p>    There is no limit on the number of transactions in day but transaction   amount per day limit is there as per RBI guidelines.</p>";
    }else{
      titlename = "Login Help";
      textData =
          "<p><h3><a href='http://www.santander.co.uk/uk/help-support/mobile-banking'>How to use Mobile Banking</a></h3></p><p>To make Mobile Banking as easy to use as possible you’ll see your accounts listed as soon as you log on.</p><p>To transact or view more details of your banking, savings and credit card accounts simply click on your chosen account and you will be shown the range of options available.</p><br><br><h3><a href='http://www.santander.co.uk/uk/help-support/mobile-banking'>View balances</a></h3><br><p>You can see the balances of your current accounts, savings accounts,mortgages, investments and loans and the details of your insurance policy or policies. Not all accounts will be available to view so you may hold ones which don’t appear.</p><ul><li>Select the account you want to check</li></ul><p>· You will see details of the accounts you hold with us on the home screen</p><br><br><h3><a href='http://www.santander.co.uk/uk/help-support/mobile-banking'>View mandates</a></h3><br><p>To view your Direct Debits and standing orders:</p><ul><li>Select the account you wish to view the mandates on</li></ul><p>· Then select \'standing orders\' or \'Direct Debits\' depending on which one you wish to view and a list of your mandates will be available to view.</p><ul><li>See the<a href='http://www.santander.co.uk/info/videohub/helping-you-understand-mobile-banking'>Mobile Banking Video Guides</a>section to find out more viewing your mandates.</li></ul><br><br>   <h3><a href='http://www.santander.co.uk/uk/help-support/mobile-banking'>View transactions</a></h3><br><p>Check your current accounts, saving accounts, credit cards and FlexibleOffset Mortgage between dates over the last 4 years.</p><ul><li>Select the account you want to view</li></ul><p>· Click ‘Transactions’ or 'Recent transactions' depending on the account you’re looking at</p><ul><li>You will see a list of transactions which you can scroll down</li><li>Click on specific transactions to see more details</li></ul><br><br><h3><a href='http://www.santander.co.uk/uk/help-support/mobile-banking'>Search transactions by date</a></h3><br><p>Find specific transactions in your current accounts, savings accounts,credit card accounts and Flexible Offset Mortgage.</p><ul><li>Select the account you want to view</li></ul><p>· Click 'Transactions' or 'Recent transactions' depending on the account you’re looking at</p><p>· Click on 'Dates' and you’ll be able to select the dates you want to search from the calendar shown</p><ul><li>Confirm by clicking 'Show this range' underneath the calendar</li></ul><p> · The search will show you the nearest transaction to the date you’ve selected, if one was not made on the date itself</p><br><br><h3><a href='http://www.santander.co.uk/uk/help-support/mobile-banking'>View account details</a></h3><br><p>Easily check your current accounts, savings accounts, credit card accountsand Flexible Offset Mortgage.</p><ul><li>Select the account</li><li>Select the 'Account details' button</li></ul><p>· You'll see a screen showing the balance, available balance, account number, sort code and type. You'll also see the account's BIC and IBAN numbers if relevant; you might need these to make an international transfer</p><br><br><h3><a href='http://www.santander.co.uk/uk/help-support/mobile-banking'>View and set up alerts</a></h3><br><p>See which text or email alerts you have set up on your accounts. There arethree alerts you can set up from your mobile, showing: your weekly balance; when your balance goes above an amount you specify; and when your balance goes below an amount you specify, and there are even more alerts available to set up within Online Banking.</p><ul><li>Select the account you'd like to view</li><li>Select the 'Alerts' button</li><li>You will see a screen showing the alerts that you have set up</li></ul><p>· For current and savings accounts you will also see a \'Set up a new alert\'button</p><p>· Fill in the amount for the alert you’ve chosen and phone or email detailsand click ‘Set up Alert’</p><p>· You will see a summary of the alert you’re setting up, click 'Confirm'</p><p>For credit cards you will need to use Online Banking to set up all newalerts</p>";
    }
  }
  Widget build(BuildContext context) {
    return Scaffold(
        // backgroundColor: Palette.primaryColor,//Colors.green.shade100,
      body: SafeArea(
        child: Container(
          child: Column(
            children: [
              AppToolbarView(titleName: titlename),
              Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(padding),
                    child: SingleChildScrollView(
                        child: HtmlWidget(textData)
                    ),
                  )
              ),
            ],
          ),
        ),
      ),
    );
  }
}
