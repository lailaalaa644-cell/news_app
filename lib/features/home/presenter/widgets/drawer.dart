import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:material_ui/material_ui.dart';

import 'package:news_app/core/gen/assets.gen.dart';
import 'package:news_app/core/l10n/app_localizations.dart';
import 'package:news_app/core/provider/setting_provider.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:news_app/core/utils/shared_pref_storge_utils.dart';
import 'package:provider/provider.dart';

class AppDrawer extends StatelessWidget {
  AppDrawer({super.key, required this.onTap});
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;
    final textThem = Theme.of(context).textTheme;
    final provider = Provider.of<SettingProvider>(context);
    return Drawer(
      surfaceTintColor: AppColors.borderColor,
      backgroundColor: AppColors.black,
      shape: RoundedRectangleBorder(),
      width: 250,
      child: Column(
        children: [
          Container(
            height: 160,
            width: double.infinity,
            decoration: BoxDecoration(color: AppColors.white),
            child: Center(
              child: Text(
                appLocalization.appName,
                style: textThem.headlineSmall!.copyWith(color: AppColors.black),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              spacing: 24,
              children: [
                Bounceable(
                  onTap: onTap,
                  child: Row(
                    spacing: 8,
                    children: [
                      Assets.icons.home.svg(color: AppColors.white),
                      Text(
                        appLocalization.goToHome,
                        style: textThem.titleLarge!.copyWith(
                          fontWeight: .w700,
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(),
                Column(
                  spacing: 8,
                  children: [
                    Row(
                      spacing: 8,
                      children: [
                        Assets.icons.them.svg(color: AppColors.white),
                        Text(
                          appLocalization.theme,
                          style: textThem.titleLarge!.copyWith(
                            fontWeight: .w700,
                            color: AppColors.white,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(
                        color: AppColors.scaffoldDarkColor,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.white),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton(
                          value: provider.currentThemeMode,
                          isExpanded: true,
                          dropdownColor: AppColors.black,
                          icon: Icon(
                            Icons.arrow_drop_down,
                            color: AppColors.white,
                            size: 22,
                          ),
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(color: AppColors.white),
                          items: [
                            DropdownMenuItem(
                          
                              value: ThemeMode.light,
                              child: Text(appLocalization.light),
                            ),
                            DropdownMenuItem(
                              onTap: () async {
                              
                                provider.changeThemeMode(ThemeMode.dark);
                              },
                              value: ThemeMode.dark,
                              child: Text(appLocalization.dark),
                            ),
                          ],
                          onChanged: (value) {
                            provider.changeThemeMode(value!);
                          },
                        ),
                      ),
                    ),
                  ],
                ),
                Divider(),
                Column(
                  spacing: 8,
                  children: [
                    Row(
                      spacing: 8,
                      children: [
                        Assets.icons.lang.svg(color: AppColors.white),
                        Text(
                          appLocalization.language,
                          style: textThem.titleLarge!.copyWith(
                            fontWeight: .w700,
                            color: AppColors.white,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(
                        color: AppColors.scaffoldDarkColor,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.white),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton(
                          value: provider.currentLanguage,
                          isExpanded: true,
                          dropdownColor: AppColors.black,
                          icon: Icon(
                            Icons.arrow_drop_down,
                            color: AppColors.white,
                            size: 22,
                          ),
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(color: AppColors.white),
                          items: [
                            DropdownMenuItem(
                              value: "en",
                              child: Text(appLocalization.english),
                            ),
                            DropdownMenuItem(
                              value: "ar",
                              child: Text(appLocalization.arabic),
                            ),
                          ],
                          onChanged: (value) {
                            provider.changeLanguage(value.toString());
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
