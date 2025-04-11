
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/ui/Login/splash/bloc/splash_event.dart';
import 'package:mbank_app_flutter/ui/Login/splash/bloc/splash_state.dart';

class SplashBloc extends Bloc<SplashEvent,SplashState>{

  SplashBloc():super(PingSuccess()){


  }
}