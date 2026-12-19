import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/gen/assets.gen.dart';
import 'package:news_app/core/l10n/app_localizations.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:news_app/features/home/data/category_data.dart';

class CategoryContener extends StatelessWidget {
  new({super.key, required this.index});
  int index;
  @override
  Widget build(BuildContext context) {
    final textThem = Theme.of(context).textTheme;
    final appLocalization = AppLocalizations.of(context)!;
    final categories = getCategoryData(context);
    return Container(
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppColors.black,
        image: DecorationImage(image: categories[index].img, fit: BoxFit.fill),
      ),
      padding: EdgeInsets.all(6),
      child: Directionality(
        textDirection: index % 2 != 0 ? TextDirection.ltr : TextDirection.rtl,
        child: Align(
          alignment: .centerStart,
          child: Column(
            spacing: 16,
            mainAxisAlignment: .center,
            crossAxisAlignment: .center,
            children: [
              Text(
                categories[index].name,
                style: textThem.headlineSmall!.copyWith(
                  fontSize: 30,
                  color: AppColors.getInputColor(context),
                ),
              ),
              Container(
                height: 55,
                width: 143,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(85),
                  color: AppColors.getOverlayColor(context),
                ),
                child: Row(
                  spacing: 8,
                  mainAxisAlignment: .start,
                  children: [
                    CircleAvatar(
                      radius: 27,
                      backgroundColor: AppColors.getInputColor(context),
                      child: index % 2 != 0
                          ? Assets.icons.back.svg(
                              color: AppColors.getIconColor(context),
                            )
                          : Assets.icons.backRight.svg(
                              color: AppColors.getIconColor(context),
                            ),
                    ),
                    Text(
                      appLocalization.viewAll,
                      style: textThem.headlineSmall!.copyWith(
                        fontWeight: .w500,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
