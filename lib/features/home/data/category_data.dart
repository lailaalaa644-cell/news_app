import 'package:flutter/widgets.dart';
import 'package:news_app/core/gen/assets.gen.dart';
import 'package:news_app/core/l10n/app_localizations.dart';
import 'package:news_app/core/provider/setting_provider.dart';
import 'package:news_app/features/home/data/models/category_model.dart';
import 'package:provider/provider.dart';

List<CategoryModel> getCategoryData(BuildContext context) {
  final appLocalization = AppLocalizations.of(context)!;
  final isDark = Provider.of<SettingProvider>(context).isDarkMode();
  return [
    CategoryModel(
      id: "general",
      img: !isDark
          ? Assets.imgs.category.generalDark.provider()
          : Assets.imgs.category.general.provider(),
      name: appLocalization.general,
    ),
    CategoryModel(
            id: "business",
      img: !isDark
          ? Assets.imgs.category.busniessDark.provider()
          : Assets.imgs.category.busniess.provider(),
      name: appLocalization.business,
    ),
    CategoryModel(
            id: "entertainment",
      img: !isDark
          ? Assets.imgs.category.entertainmentDark.provider()
          : Assets.imgs.category.entertainment.provider(),
      name: appLocalization.entertainment,
    ),
    CategoryModel(
            id: "health",
      img: !isDark
          ? Assets.imgs.category.helthDark.provider()
          : Assets.imgs.category.helth.provider(),
      name: appLocalization.health,
    ),
    CategoryModel(
            id: "science",
      img: !isDark
          ? Assets.imgs.category.scienceDark.provider()
          : Assets.imgs.category.science.provider(),
      name: appLocalization.science,
    ),
    CategoryModel(
      id: "technology",
      img: !isDark
          ? Assets.imgs.category.technologyDark.provider()
          : Assets.imgs.category.technology.provider(),
      name: appLocalization.technology,
    ),
    CategoryModel(
      id: "sports",
      img: !isDark
          ? Assets.imgs.category.sportDark.provider()
          : Assets.imgs.category.sport.provider(),
      name: appLocalization.sports,
    ),
  ];
}
