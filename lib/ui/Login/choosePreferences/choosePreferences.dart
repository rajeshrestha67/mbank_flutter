import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/l10n/app_localizations.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/l10n/localizatoinBloc/localization_bloc.dart';
import 'package:mbank_app_flutter/support/RouteContants.dart';
import 'package:mbank_app_flutter/support/decoration/Styles.dart';
import 'package:mbank_app_flutter/support/utils/AssetsManager.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/theme/themeBloc/theme_bloc.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/CustomButton.dart';


class ChoosePreferences extends StatefulWidget {
  const ChoosePreferences({super.key});

  @override
  State<ChoosePreferences> createState() => _ChoosePreferencesState();
}

class _ChoosePreferencesState extends State<ChoosePreferences> {
  late bool isEnglish;
  late int selectedLanguage;

  @override
  void initState() {
    super.initState();
    isEnglish = context.read<LocalizationBloc>().state == const Locale('en');
    selectedLanguage = isEnglish ? 1 : 2;
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              height: height,
              width: width,
              decoration: linearGradient(context),
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: padding,
                top: padding,
                right: padding,
                bottom: 65,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image(
                    color: Colors.white,
                    image: AssetImage(
                        '${AssetsManager.getAssetFilePath()}img_bank_banner.png'),
                  ),
                  themeModeSetting(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget themeModeSetting() {
    return Container(
      height: MediaQuery.of(context).size.height * .42,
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
            Text(
              AppLocalizations.of(context)!.chooseYourPreferences,
              style: TextStyle(
                  color: Theme.of(context).textTheme.bodySmall!.color,
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            themeSettings(),
            const SizedBox(height: 20),
            languageSettings(),
            const SizedBox(height: 40),
            submitButton(),
          ],
        ),
      ),
    );
  }

  Widget themeSettings() {
    final WidgetStateProperty<Icon?> thumbIcon =
        WidgetStateProperty.resolveWith<Icon?>(
      (Set<WidgetState> states) {
        if (states.contains(WidgetState.selected)) {
          return const Icon(Icons.nights_stay);
        }
        return const Icon(Icons.wb_sunny_rounded);
      },
    );

    final WidgetStateProperty<Color?> thumbColor =
        WidgetStateProperty.resolveWith<Color?>(
      (Set<WidgetState> states) {
        if (states.contains(WidgetState.selected)) {
          return Colors.white;
        }
        return Colors.black54;
      },
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          context.read<ThemeBloc>().state == ThemeMode.dark
              ? AppLocalizations.of(context)!.darkTheme
              : AppLocalizations.of(context)!.lightTheme,
          style: TextStyle(
              color: Theme.of(context).textTheme.bodySmall!.color,
              fontSize: 18),
        ),
        Switch(
          thumbIcon: thumbIcon,
          thumbColor: thumbColor,
          trackColor: WidgetStateProperty.resolveWith<Color?>(
            (Set<WidgetState> states) {
              return Palette.primaryColor;
            },
          ),
          value: context.read<ThemeBloc>().state == ThemeMode.dark,
          onChanged: (value) {
            context.read<ThemeBloc>().add(ThemeChanged(value));
          },
        ),
      ],
    );
  }

  Widget languageSettings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
        AppLocalizations.of(context)!.chooseLanguage,
          style: TextStyle(
            color: Theme.of(context).textTheme.bodyLarge!.color,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        Row(
          children: [
            Expanded(
              child: ListTile(
                title: Text("English"),
                leading: Radio<int>(
                  value: 1,
                  groupValue: selectedLanguage,
                  activeColor: Colors.red,
                  fillColor: WidgetStateProperty.all(Palette.primaryColor),
                  splashRadius: 20,
                  onChanged: (int? value) {
                    setState(() {
                      final currentLocale = context.read<LocalizationBloc>().state;
                      final newLanguage = currentLocale == const Locale('en')
                          ? AppLanguage.nepali
                          : AppLanguage.english;
                      context.read<LocalizationBloc>().add(LocalizationChanged(newLanguage));
                      selectedLanguage = value!;
                    });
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
                  fillColor: WidgetStateProperty.all(Palette.primaryColor),
                  splashRadius: 25,
                  onChanged: (int? value) {
                    setState(() {
                      final currentLocale = context.read<LocalizationBloc>().state;
                      final newLanguage = currentLocale == const Locale('en')
                          ? AppLanguage.nepali
                          : AppLanguage.english;
                      context.read<LocalizationBloc>().add(LocalizationChanged(newLanguage));
                      selectedLanguage = value!;
                    });
                  },
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget submitButton() {
    return GestureDetector(
      onTap: () {
        SharedPreferenceManager.setPreferencesShown(true);

        Navigator.pushNamed(context, RouteConstants.walkThrough);
      },
      child: const CustomButton(titleName: "Apply"),
    );
  }
}
