import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/constants/CategoryServiceConstants.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';

import '../../network/apiResponse/CategoryResponse.dart';
import '../services/internetPayment/InternetPaymentView.dart';

class CategoryServiceView extends StatelessWidget {
  final Services services;

  const CategoryServiceView({Key? key, required this.services})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    print('${services.service}');
    return SafeArea(
        child: Scaffold(
      body: Container(
        color: Palette.getBackgroundColorWithOpacity(),
        child: Column(
          children: [
            AppToolbarView(titleName: "${services.service}"),
            loadServiceWidget(),
          ],
        ),
      ),
    ));
  }

  Widget loadServiceWidget() {
    debugPrint("CategoryServiceView : ${services.uniqueIdentifier}");
    CategoryServiceConstants serviceConstants =
        CategoryServiceConstants.values.byName(services.uniqueIdentifier!);

    debugPrint("service constants name:: ${serviceConstants.name}");
    debugPrint("service constants: $serviceConstants");
    debugPrint("service enum: ${CategoryServiceConstants.arrownet_topup}");

    switch (serviceConstants) {
      case CategoryServiceConstants.arrownet_topup:
      case CategoryServiceConstants.broadlink_topup:
      case CategoryServiceConstants.techmind_topup:
      case CategoryServiceConstants.barahi_topup:
      case CategoryServiceConstants.classictech_topup:
      case CategoryServiceConstants.reliant_topup:
      case CategoryServiceConstants.sunfarmer_topup:
      case CategoryServiceConstants.loop_topup:
      case CategoryServiceConstants.ultranet_topup:
      case CategoryServiceConstants.firstlink_topup:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), InternetPaymentFragment.newInstance(serviceDetail)).commit();

        return InternetPaymentView(services: services);
      case CategoryServiceConstants.websurfer_topup:
      case CategoryServiceConstants.skyinternet_topup:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), InternetPaymentFragment1.newInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.worldlink_online_topup:
      case CategoryServiceConstants.vianet_online_topup:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), TopUpWlinkFragment.getInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.cgnet_topup:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), CGNetCustomerDetailFragment.getInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.nea_online_topup:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), TopUpNeaFragment.getInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.ARS:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), AirlinesTicketingFragment.airlinesTicketingInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.khanepani_online_topup:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), KhanePaniFragment.getInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.movie_ticket_booking:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), MovieListFragment.getInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );

      case CategoryServiceConstants.nepal_life_insurance:
      case CategoryServiceConstants.prabhu_life_insurance:
      case CategoryServiceConstants.sura_life_insurance:
      case CategoryServiceConstants.jyoti_life_insurance:
      case CategoryServiceConstants.reliance_life_insurance:
      case CategoryServiceConstants.union_life_insurance:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), InsuranceViewFragment.newInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.sagarmatha_insurance:
      case CategoryServiceConstants.nlg_insurance:
      case CategoryServiceConstants.premier_insurance:
      case CategoryServiceConstants.siddhartha_insurance_non_life:
      case CategoryServiceConstants.himalayan_general_insurance_non_life:
      case CategoryServiceConstants.general_insurance:
      case CategoryServiceConstants.ajod_insurance:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), InsuranceViewFragment1.newInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );

      case CategoryServiceConstants.tootle_topup:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), TootleFragment.newInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.prabhu_insurance_non_life:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), InsuranceViewFragment2.newInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.hotel_booking:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), HotelBokkingFragment.getInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.hetauda_kanipani:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), HetaudaKhanepaniFragment.getInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.Sky_topup:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), TvPaymentFragment1.newInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.max_topup:
      case CategoryServiceConstants.mero_tv:
      case CategoryServiceConstants.prabhutv_ott_topup:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), TvPaymentFragment.newInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.ncell_data_pack:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), DataPackPaymentFragment.newInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.credit_card_payment:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), new CreditCardFragment()).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.broker_payment:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), new BrokerPaymentFragment()).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.prabhu_capital_demat:
      case CategoryServiceConstants.sunrise_capital_demat:
      case CategoryServiceConstants.laxmi_capital_demat:
      case CategoryServiceConstants.sanima_capital_demat:
      case CategoryServiceConstants.nicasia_capital_demat:
      case CategoryServiceConstants.siddhartha_capital_demat:
      case CategoryServiceConstants.premier_securities_capital_demat:
      case CategoryServiceConstants.primo_securities_capital_demat:
      case CategoryServiceConstants.imperial_securities_capital_demat:
      case CategoryServiceConstants.dipshikha_capital_demat:
      case CategoryServiceConstants.civil_capital_demat:
      case CategoryServiceConstants.online_securities_capital_demat:
      case CategoryServiceConstants.crystal_kanchanjunga_capital_demat:
      case CategoryServiceConstants.muktinath_capital_demat:
      case CategoryServiceConstants.secured_securities_capital_demat:
      case CategoryServiceConstants.national_merchant_capital_demat:
      case CategoryServiceConstants.abc_securities_capital_demat:
      case CategoryServiceConstants.naasa_securities_capital_demat:
      case CategoryServiceConstants.south_asian_securities_capital_demat:
      case CategoryServiceConstants.himalayan_capital_demat:
      case CategoryServiceConstants.kcl_astute_capital_demat:
      case CategoryServiceConstants.bhrikuti_capital_demat:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), DematFragment.getInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );

      case CategoryServiceConstants.nabil_capital_demat:
      case CategoryServiceConstants.nibl_capital_demat:
      case CategoryServiceConstants.agrawal_securities_demat:
      case CategoryServiceConstants.trishul_securities_demat:
      case CategoryServiceConstants.bok_capital_demat:
      case CategoryServiceConstants.deevyaa_securities_demat:
      case CategoryServiceConstants.kumari_capital_demat:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), DematOnlineViewFragment.getInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.government_revenue_payment:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), GovernmentPaymentFragment.getInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.government_teacher_service_commission:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), GovernmentPaymentFragment.getInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants
          .government_department_of_consular_services_attestation_payment:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), GovernmentPaymentFragment.getInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.government_no_objection_letter:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), GovernmentPaymentFragment.getInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants
          .government_department_of_information_and_broadcasting:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), GovernmentPaymentFragment.getInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );

      case CategoryServiceConstants.government_merokitta_survey_department:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), GovernmentPaymentFragment.getInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.cit_pension_yojana:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), CitInquiryPaymentFragment.newInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.social_welfare_council:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), SwcInquiryPaymentFragment.newInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );

      case CategoryServiceConstants.bluebook_renewal:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), BlueBookFragment.newInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );

      case CategoryServiceConstants.social_security_fund:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), SsfInquiryPaymentFragment.newInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.bus_sewa:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), BusViewFragment.newInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );

      case CategoryServiceConstants.KUKL:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), KuklFragment.getInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );

      case CategoryServiceConstants.traffic_fine_payments:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), TrafficPaymentFragment.getInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.watermark_payment:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), WatermarkPaymentFragment.getInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.pathao_topup:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), PathaoFragment.getInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.ntc_data_pack:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), DataPackPaymentFragment.newInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.school_fee_payment:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), SelectSchoolTypeFragment.newInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.fifa_worldcup_nettv:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), WorldcupFragment.newInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      case CategoryServiceConstants.fifa_worldcup_dishhome:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), WorldcupDishHomeFragment.newInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
      default:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), TopUpFragment1.getInstance(serviceDetail)).commit();
        return Container(
          child: Text(serviceConstants.toString()),
        );
    }
  }
}
