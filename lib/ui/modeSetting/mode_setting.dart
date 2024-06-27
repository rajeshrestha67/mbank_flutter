import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../configs/Dimens.dart';
import '../../configs/Palette.dart';
import '../../l10n/localizatoinBloc/localization_bloc.dart';
import '../../support/RouteContants.dart';
import '../../theme/themeBloc/theme_bloc.dart';
import '../custom/appToolbar/AppToolbar.dart';

class ModeSettingView extends StatefulWidget {
  const ModeSettingView({super.key});

  @override
  State<ModeSettingView> createState() => _ModeSettingViewState();
}

class _ModeSettingViewState extends State<ModeSettingView> {

  late bool isEnglish;
  late int selectedLanguage;
  late bool isDarkMode;
  late int selectedTheme;

  @override
  void initState() {
    super.initState();
    isEnglish = context.read<LocalizationBloc>().state == const Locale('en');
    selectedLanguage = !isEnglish ? 1 : 2;
    isDarkMode = context.read<ThemeBloc>().state == ThemeMode.dark;
    selectedTheme = !isDarkMode ? 1 : 2;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppToolbarView(
              titleName: 'Mode Settings',
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(
                  left: padding,
                  top: padding,
                  right: padding,
                  bottom: 65,
                ),
                child: Column(
                  children: [
                    themeModeSetting(),
                    languageSetting(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget themeModeSetting() {
    final textColor = Theme.of(context).textTheme.bodyLarge!.color;

    return Container(
      height: 160,
      width: MediaQuery.of(context).size.width,
      margin: const EdgeInsets.symmetric(vertical: margin),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onPrimaryContainer,
        borderRadius: BorderRadius.circular(20.0),
        boxShadow: const [
          BoxShadow(spreadRadius: 1, color: Colors.black26, blurRadius: 2)
        ],
      ),
      child: Padding(
        padding:
            const EdgeInsets.symmetric(horizontal: padding, vertical: padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Choose Theme Mode",
              style: TextStyle(
                color: textColor!,
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 20,),
            Row(
              children: [
                Expanded(
                  child: ListTile(
                    title: const Text('Light Theme'),
                    leading: Radio<int>(
                      value: 1,
                      groupValue: selectedTheme,
                      activeColor: Colors.red,
                      fillColor: WidgetStateProperty.all(Palette.primaryColor),
                      splashRadius: 20,
                      onChanged: (int? value) {
                        setState(() {
                          selectedTheme = value!;
                          context.read<ThemeBloc>().add(
                            ThemeChanged(!isDarkMode),
                          );
                          Future.delayed(const Duration(milliseconds: 90), () {
                            Navigator.pushNamed(context, RouteConstants.loginViewRedesign);
                          });

                        });
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: ListTile(
                    title: const Text('Dark Theme'),
                    leading: Radio<int>(
                      value: 2,
                      groupValue: selectedTheme,
                      fillColor:  WidgetStateProperty.all(Palette.primaryColor),
                      splashRadius: 25,
                      onChanged: (int? value) {
                        setState(() {
                          selectedTheme = value!;
                          context.read<ThemeBloc>().add(
                            ThemeChanged(!isDarkMode),
                          );
                          Future.delayed(const Duration(milliseconds: 90), () {
                            Navigator.pushNamed(context, RouteConstants.loginViewRedesign);
                          });

                        });
                      },
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget languageSetting() {

    final textColor = Theme.of(context).textTheme.bodyLarge!.color;

    return Container(
      height: 160,
      margin: const EdgeInsets.symmetric(vertical: margin),
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onPrimaryContainer,
        borderRadius: BorderRadius.circular(20.0),
        boxShadow: const [
          BoxShadow(spreadRadius: 1, color: Colors.black26, blurRadius: 2)
        ],
      ),
      child: Padding(
        padding:
        const EdgeInsets.symmetric(horizontal: padding, vertical: padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Choose Language",
              style: TextStyle(
                color: textColor!,
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 20,),
            Row(
              children: [
                Expanded(
                  child: ListTile(
                    title: const Text('English'),
                    leading: Radio<int>(
                      value: 1,
                      groupValue: selectedLanguage,
                      activeColor: Colors.red,
                      fillColor: WidgetStateProperty.all(Palette.primaryColor),
                      splashRadius: 20,
                      onChanged: (int? value) {
                        setState(() {
                          selectedLanguage = value!;

                        });
                        _showLanguageChangeDialog();
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: ListTile(
                    title: const Text(' नेपाली'),
                    leading: Radio<int>(
                      value: 2,
                      groupValue: selectedLanguage,
                      fillColor:  WidgetStateProperty.all(Palette.primaryColor),
                      splashRadius: 25,
                      onChanged: (int? value) {
                        setState(() {
                          selectedLanguage = value!;
                          context.read<LocalizationBloc>().add(
                            LocalizationChanged(!isEnglish),
                          );
                        });
                        _showLanguageChangeDialog();
                      },
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguageChangeDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Are you sure you want to change the language?'),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
                setState(() {
                  isEnglish = context.read<LocalizationBloc>().state == const Locale('en');
                  selectedLanguage = isEnglish ? 1 : 2;
                });
              },
            ),
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                Navigator.of(context).pop();
                context.read<LocalizationBloc>().add(
                  LocalizationChanged(selectedLanguage == 1),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
