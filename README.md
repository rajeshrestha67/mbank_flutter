# mbank_app_flutter

An Application for mBank

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://flutter.dev/docs/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://flutter.dev/docs/cookbook)

For help getting started with Flutter, view our
[online documentation](https://flutter.dev/docs), which offers tutorials,
samples, guidance on mobile development, and a full API reference.



//////////////////////////////////
Generate class_name.freezed.dart
//////////////////////////////
add dependency:flutter pub add build_runner
then run: flutter pub run build_runner build


////////////////////////////////////////
steps to make new module
///////////////////////////////////////

1. create new assets directory eg : mbank
2. create new main file under lib dir: mbank_main
    - change clientId, clientSecret, (base url is same for all client)
    - set asset dir name eg: assetDir: 'mbank'
    - change theme colors
3. create flutter_launcher_icons-"moduleName".yaml file
    - eg: flutter_launcher_icons-mbank.yaml
    - change assets directory 
    - add assets path in pubspec.yaml  - assets/mbank/

4. run following command
    - flutter pub run flutter_launcher_icons:main -f flutter_launcher_icons*
    - (this will create all icons, creates icons for new and recreates for existing) (need to create only new, no need to recreate older ones)
5. Generate Flavor
    - Click on Flavor (near run button)
   - edit configuration 
   - click + button on Top Left 
   - click Flutter 
   - give module name:  eg: "Flavor: mBank"
   - entry point: mbank_main.dart (select from lib dir)
   - additional run args: --flavor mBank

Note : Don't forget to check "Store as project file" on top Right

add flavor in
   - android/app/build.gradle


////////////////////////////////////////////////////////////////////////////
run this command after adding the localization text in terminal
flutter gen-l10n

////////////////////////////////////////////////////////////////////////////
localization package
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

late AppLocalizations localizations;
localizations = AppLocalizations.of(context)!;

/////////////////////////////////////////////////////////////////////////////
# flutter_flavorizr file setup workaround
    flutter pub run flutter_flavorizr // if not create flavorizr.yaml file the run this 
    flutter pub run flutter_flavorizr flavorizr.yaml // if we create flavorizr.yaml then run this

# To add flavor in Edit Configuration
    1. Click on edit configuration
    2. Click on plus icon and add flutter
    3. Now set Name :- AppName
    4. Dart entrypoint: /Users/bikeshthakur/Desktop/untitled_folder_4/lib/core/configFiles/main_apple.dart
    5. Additional run args: --flavor Apple --dart-define=FLAVOR=Apple
    6. Then click on store as project file
    7. then apply and ok and select sechme and run.
    