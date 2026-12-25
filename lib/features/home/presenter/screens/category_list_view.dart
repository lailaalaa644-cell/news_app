
import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/l10n/app_localizations.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:news_app/features/home/data/category_data.dart';
import 'package:news_app/features/home/data/models/category_model.dart';
import 'package:news_app/features/home/presenter/widgets/category_contener.dart';

class CategoryListView extends StatelessWidget {
  const CategoryListView({
    super.key,
    required this.onCategorySelected,
  });

  final ValueChanged<CategoryModel> onCategorySelected;

  @override
  Widget build(BuildContext context) {
    final categories = getCategoryData(context);
    final textTheme = Theme.of(context).textTheme;
    final appLocalization = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          spacing: 16,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  appLocalization.goodMorning,
                  style: textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColors.getMainTextColor(context),
                  ),
                ),
                Text(
                  appLocalization.hereIsSomeNewsForYou,
                  style: textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColors.getMainTextColor(context),
                  ),
                ),
              ],
            ),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                return CategoryContener(
                  index: index,
                  onCategorySelected: onCategorySelected,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}