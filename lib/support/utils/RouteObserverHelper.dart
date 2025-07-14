import 'package:flutter/widgets.dart';

// Helper to manage route-aware widgets
class RouteObserverHelper {
  static final RouteObserver<PageRoute> _routeObserver = RouteObserver<PageRoute>();

  static RouteObserver<PageRoute> get observer => _routeObserver;

  static void subscribe(RouteAware routeAware, BuildContext context) {
    final route = ModalRoute.of(context);
    if (route is PageRoute) {
      _routeObserver.subscribe(routeAware, route);
    }
  }

  static void unsubscribe(RouteAware routeAware) {
    _routeObserver.unsubscribe(routeAware);
  }
}