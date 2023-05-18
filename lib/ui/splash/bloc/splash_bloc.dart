
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/ApiFactory.dart';
import 'package:mbank_app_flutter/ui/splash/bloc/splash_event.dart';
import 'package:mbank_app_flutter/ui/splash/bloc/splash_state.dart';

class SplashBloc extends Bloc<SplashEvent,SplashState>{

  SplashBloc():super(PingSuccess()){
    final ApiFactory apiFactory=ApiFactory();
    

  }
}