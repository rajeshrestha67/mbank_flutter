enum Flavor {
  chandragiri,
  pokhararoyal,
}

class F {
  static late final Flavor appFlavor;

  static String get name => appFlavor.name;

  static String get title {
    switch (appFlavor) {
      case Flavor.chandragiri:
        return 'Chandragiri Smart mBank';
      case Flavor.pokhararoyal:
        return 'Pokhara Royal mBank';
    }
  }

}
