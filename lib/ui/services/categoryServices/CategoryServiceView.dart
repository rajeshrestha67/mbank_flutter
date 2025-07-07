import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/support/constants/CategoryServiceConstants.dart';
import 'package:mbank_app_flutter/ui/services/Broker/BrokerView.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/BusSewaView.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/CableCarView.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/revenuePayment/revenuePaymentView.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/TrafficView.dart';
import 'package:mbank_app_flutter/ui/services/Insurance/ui/InsuranceGenericView/InsuranceGenericView.dart';
import 'package:mbank_app_flutter/ui/services/Internet/CgInternet/CgInternetView.dart';
import 'package:mbank_app_flutter/ui/services/Internet/DishHomeInternetTv/DishHomeInternetView.dart';
import 'package:mbank_app_flutter/ui/services/Internet/GenericInternet/InternetGenericView.dart';
import 'package:mbank_app_flutter/ui/services/Internet/InternetDefaultTopUpView/InternetDefaultTopUpView.dart';
import 'package:mbank_app_flutter/ui/services/Internet/InternetGeneralView/InternetGeneralView.dart';
import 'package:mbank_app_flutter/ui/services/Internet/InternetTopUp/InternetTopUpView.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/KhanePaniView.dart';
import 'package:mbank_app_flutter/ui/services/Landline/LandlineTopUpView.dart';
import 'package:mbank_app_flutter/ui/services/TV/TvView.dart';
import 'package:mbank_app_flutter/ui/services/dataPack/DataPackPagkagesView.dart';

class CategoryServiceView extends StatelessWidget {
  final Services services;
  final String serviceCatUid;

  const CategoryServiceView({Key? key, required this.services, required this.serviceCatUid}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _getServiceWidget(services);
  }

  Widget _getServiceWidget(Services services) {
    CategoryServiceConstants? serviceConstants;
    if (serviceCatUid == "cable_car") {
      return CableCarView(services: services);
    } else if (serviceCatUid == "internet") {
      try {
        serviceConstants = CategoryServiceConstants.values.byName(services.uniqueIdentifier!);
      } catch (e) {
        return InternetDefaultTopUpView(service: services);
      }
      switch (serviceConstants) {
        //CG Internet
        case CategoryServiceConstants.cgnet_topup:
          return CgInternetView(service: services);
        //Internet TopUP
        case CategoryServiceConstants.adslv_online_topup:
        case CategoryServiceConstants.adslu_online_topup:
        case CategoryServiceConstants.nt_wimax_internet_topup:
        case CategoryServiceConstants.nt_ftth_internet_topup:
          return InternetTopUpView(service: services);
        // DishHome Internet
        case CategoryServiceConstants.dishhome_online_topup:
          return DishHomeInternetView(service: services);
        //General Internet
        case CategoryServiceConstants.worldlink_online_topup:
        case CategoryServiceConstants.firstlink_topup:
        case CategoryServiceConstants.classictech_topup:
        case CategoryServiceConstants.broadlink_topup:
        case CategoryServiceConstants.reliant_topup:
        case CategoryServiceConstants.loop_topup:
        case CategoryServiceConstants.ultranet_topup:
          return InternetGeneralView(service: services);
        //Generic Internet
        case CategoryServiceConstants.vianet_online_topup:
        case CategoryServiceConstants.arrownet_topup:
        case CategoryServiceConstants.wifi_nepal:
        case CategoryServiceConstants.webnetwork_topup:
        case CategoryServiceConstants.techmind_topup:
          return InternetGenericView(service: services);
        default:
          return InternetDefaultTopUpView(service: services);
      }
    } else if (serviceCatUid == "tv") {
      try {
        serviceConstants = CategoryServiceConstants.values.byName(services.uniqueIdentifier!);
      } catch (e) {
        return TvView(
          service: services,
          serviceCategoryId: serviceCatUid,
        );
      }
      switch (serviceConstants) {
        // For DishHome TV also
        case CategoryServiceConstants.dishhome_online_topup:
          return DishHomeInternetView(service: services);
        case CategoryServiceConstants.simtv_online_topup:
        case CategoryServiceConstants.prabhutv_topup:
          return InternetTopUpView(service: services);
        default:
          return TvView(
            service: services,
            serviceCategoryId: serviceCatUid,
          );
      }
    } else if (serviceCatUid == "insurance") {
      try {
        serviceConstants = CategoryServiceConstants.values.byName(services.uniqueIdentifier!);
      } catch (e) {
        return InsuranceGenericView(service: services);
      }
      switch (serviceConstants) {
        case CategoryServiceConstants.prabhu_life_insurance:
        case CategoryServiceConstants.rastriya_beema_sansthan:
        case CategoryServiceConstants.reliable_life_insurance:
        case CategoryServiceConstants.sanima_general_insurance:
        case CategoryServiceConstants.siddhartha_insurance_non_life:
        case CategoryServiceConstants.united_non_life_insurance:
        case CategoryServiceConstants.surya_jyoti_loan_repayment:
        case CategoryServiceConstants.nlg_insurance:
        case CategoryServiceConstants.ajod_insurance:
        case CategoryServiceConstants.nepal_life_insurance:
        case CategoryServiceConstants.sun_life_insurance_payment:
        case CategoryServiceConstants.reliance_life_insurance:
        case CategoryServiceConstants.citizen_life_insurance:
          return InsuranceGenericView(service: services);
        default:
          return InsuranceGenericView(service: services);
      }
    } else {
      try {
        serviceConstants = CategoryServiceConstants.values.byName(services.uniqueIdentifier!);
      } catch (e) {
        serviceConstants = null;
      }
    }

    switch (serviceConstants) {
      case CategoryServiceConstants.barahi_topup:
      case CategoryServiceConstants.sunfarmer_topup:
      case CategoryServiceConstants.websurfer_topup:
      case CategoryServiceConstants.skyinternet_topup:
        return defaultView();
      case CategoryServiceConstants.nea_online_topup:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), TopUpNeaFragment.getInstance(serviceDetail)).commit();
        return defaultView();
      case CategoryServiceConstants.ARS:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), AirlinesTicketingFragment.airlinesTicketingInstance(serviceDetail)).commit();
        return defaultView();
      case CategoryServiceConstants.khanepani_online_topup:
        return KhanePaniView(services: services);
      case CategoryServiceConstants.pstn_online_topup:
        return LandlineTopUpView(services: services);
      case CategoryServiceConstants.movie_ticket_booking:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), MovieListFragment.getInstance(serviceDetail)).commit();
        return defaultView();

      case CategoryServiceConstants.sura_life_insurance:
      case CategoryServiceConstants.jyoti_life_insurance:
      case CategoryServiceConstants.union_life_insurance:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), InsuranceViewFragment.newInstance(serviceDetail)).commit();
        return defaultView();
      case CategoryServiceConstants.sagarmatha_insurance:
      case CategoryServiceConstants.premier_insurance:
      case CategoryServiceConstants.himalayan_general_insurance_non_life:
      case CategoryServiceConstants.general_insurance:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), InsuranceViewFragment1.newInstance(serviceDetail)).commit();
        return defaultView();

      case CategoryServiceConstants.tootle_topup:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), TootleFragment.newInstance(serviceDetail)).commit();
        return defaultView();
      case CategoryServiceConstants.prabhu_insurance_non_life:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), InsuranceViewFragment2.newInstance(serviceDetail)).commit();
        return defaultView();
      case CategoryServiceConstants.hotel_booking:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), HotelBokkingFragment.getInstance(serviceDetail)).commit();
        return defaultView();
      case CategoryServiceConstants.hetauda_kanipani:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), HetaudaKhanepaniFragment.getInstance(serviceDetail)).commit();
        return defaultView();
      case CategoryServiceConstants.Sky_topup:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), TvPaymentFragment1.newInstance(serviceDetail)).commit();
        return defaultView();
      case CategoryServiceConstants.max_topup:
      case CategoryServiceConstants.mero_tv:
      case CategoryServiceConstants.prabhutv_ott_topup:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), TvPaymentFragment.newInstance(serviceDetail)).commit();
        return defaultView();
      case CategoryServiceConstants.ncell_data_pack:
      case CategoryServiceConstants.ntc_data_pack:
        /*return DataPackView(
          services: services,
        );*/

        return DataPackPackagesView(
          services: services,
        );
      case CategoryServiceConstants.credit_card_payment:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), new CreditCardFragment()).commit();
        return defaultView();
      case CategoryServiceConstants.broker_payment:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), new BrokerPaymentFragment()).commit();
        return BrokerView(
          services: services,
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
        return defaultView();

      case CategoryServiceConstants.nabil_capital_demat:
      case CategoryServiceConstants.nibl_capital_demat:
      case CategoryServiceConstants.agrawal_securities_demat:
      case CategoryServiceConstants.trishul_securities_demat:
      case CategoryServiceConstants.bok_capital_demat:
      case CategoryServiceConstants.deevyaa_securities_demat:
      case CategoryServiceConstants.kumari_capital_demat:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), DematOnlineViewFragment.getInstance(serviceDetail)).commit();
        return defaultView();

      case CategoryServiceConstants.government_revenue_payment:
      case CategoryServiceConstants.government_cro_payment:
      case CategoryServiceConstants.government_doc_payment:
      case CategoryServiceConstants.government_ird_payment:
      case CategoryServiceConstants.government_loksewa_payment:
      case CategoryServiceConstants.government_passport_payment:
      case CategoryServiceConstants.government_teacher_service_commission:
      case CategoryServiceConstants.government_department_of_consular_services_attestation_payment:
      case CategoryServiceConstants.government_no_objection_letter:
      case CategoryServiceConstants.government_department_of_information_and_broadcasting:
      case CategoryServiceConstants.government_merokitta_survey_department:
        return RevenuePaymentView(
          service: services,
        );

      case CategoryServiceConstants.traffic_fine_payments:
        return TrafficView(service: services);

      case CategoryServiceConstants.cit_pension_yojana:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), CitInquiryPaymentFragment.newInstance(serviceDetail)).commit();
        return defaultView();
      case CategoryServiceConstants.social_welfare_council:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), SwcInquiryPaymentFragment.newInstance(serviceDetail)).commit();
        return defaultView();

      case CategoryServiceConstants.bluebook_renewal:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), BlueBookFragment.newInstance(serviceDetail)).commit();
        return defaultView();

      case CategoryServiceConstants.social_security_fund:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), SsfInquiryPaymentFragment.newInstance(serviceDetail)).commit();
        return defaultView();
      case CategoryServiceConstants.bus_sewa:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), BusViewFragment.newInstance(serviceDetail)).commit();
        return BusSewaView(
          services: services,
        );

      case CategoryServiceConstants.KUKL:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), KuklFragment.getInstance(serviceDetail)).commit();
        return defaultView();
      case CategoryServiceConstants.watermark_payment:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), WatermarkPaymentFragment.getInstance(serviceDetail)).commit();
        return defaultView();
      case CategoryServiceConstants.pathao_topup:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), PathaoFragment.getInstance(serviceDetail)).commit();
        return defaultView();
      case CategoryServiceConstants.school_fee_payment:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), SelectSchoolTypeFragment.newInstance(serviceDetail)).commit();
        return defaultView();
      case CategoryServiceConstants.fifa_worldcup_nettv:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), WorldcupFragment.newInstance(serviceDetail)).commit();
        return defaultView();
      case CategoryServiceConstants.fifa_worldcup_dishhome:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), WorldcupDishHomeFragment.newInstance(serviceDetail)).commit();
        return defaultView();
      default:
        //getSupportFragmentManager().beginTransaction().replace(frameTopUpContainer.getId(), TopUpFragment1.getInstance(serviceDetail)).commit();
        return defaultView();
    }
  }

  Widget defaultView() {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Text(
              services.service.toString(),
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w200),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
