import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/gen/assets.gen.dart';
import 'package:news_app/core/l10n/app_localizations.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:news_app/features/home/data/category_data.dart';
import 'package:news_app/features/home/data/models/category_model.dart';
import 'package:news_app/features/home/presenter/widgets/app_bar_widget.dart';
import 'package:news_app/features/home/presenter/widgets/category_contener.dart';
import 'package:news_app/features/home/presenter/widgets/drawer.dart';

class Home extends StatelessWidget {
  new({super.key});
  CategoryModel? selectedCategories;
  @override
  Widget build(BuildContext context) {
    final categories = getCategoryData(context);
    final textThem = Theme.of(context).textTheme;
    final appLocalization = AppLocalizations.of(context)!;
    return SafeArea(
      child: Scaffold(
        drawer: AppDrawer(),
        appBar: AppBarWidget(),
        body:selectedCategories!=null?
        SizedBox():
         Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              spacing: 16,
              mainAxisAlignment: .start,
              crossAxisAlignment: .start,
              children: [
                Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      appLocalization.goodMorning,
                      style: textThem.titleLarge!.copyWith(
                        fontWeight: .w500,
                        color: AppColors.getMainTextColor(context),
                      ),
                    ),
                    Text(
                      appLocalization.hereIsSomeNewsForYou,
                      style: textThem.titleLarge!.copyWith(
                        fontWeight: .w500,
                        color: AppColors.getMainTextColor(context),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 1500,
                  child: ListView.separated(
                    physics: NeverScrollableScrollPhysics(),
                    separatorBuilder: (context, index) => SizedBox(height: 16),
                    itemCount: categories.length,
                    itemBuilder: (context, index) =>
                        CategoryContener(index: index),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
