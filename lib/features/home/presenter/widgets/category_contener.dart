import 'package:action_slider/action_slider.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/gen/assets.gen.dart';
import 'package:news_app/core/l10n/app_localizations.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:news_app/features/home/data/category_data.dart';
import 'package:news_app/features/home/data/models/category_model.dart';
import 'package:news_app/features/home/presenter/screens/selected_categorie_view.dart';

class CategoryContener extends StatelessWidget {
  new({super.key, required this.index, this.onCategorySelected});
  int index;
  final ValueChanged<CategoryModel>? onCategorySelected;
  @override
  Widget build(BuildContext context) {
    final textThem = Theme.of(context).textTheme;
    final appLocalization = AppLocalizations.of(context)!;
    final categories = getCategoryData(context);
    final category = categories[index];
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
                child: ActionSlider.standard(
                  width: 185,
                  height: 54,
                  rolling: true,
                  sliderBehavior: SliderBehavior.stretch,
                  backgroundColor: AppColors.getInputColor(context)
                      .withValues(alpha: 0.45),
                  toggleColor: AppColors.getInputColor(context),
                  icon: index % 2 != 0
                      ? Assets.icons.back.svg(
                          colorFilter: ColorFilter.mode(
                            AppColors.getIconColor(context),
                            BlendMode.srcIn,
                          ),
                        )
                      : Assets.icons.backRight.svg(
                          colorFilter: ColorFilter.mode(
                            AppColors.getIconColor(context),
                            BlendMode.srcIn,
                          ),
                        ),
                  child: Align(
                    alignment: AlignmentDirectional.center,
                    child: Padding(
                      padding: index % 2 != 0
                          ? EdgeInsetsDirectional.only(start: 25)
                          : EdgeInsetsDirectional.only(end: 25),
                      child: Text(
                        appLocalization.viewAll,
                        maxLines: 1,
                        softWrap: false,
                        overflow: TextOverflow.fade,
                        style: textThem.headlineSmall!.copyWith(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  action: (controller) async {
                    controller.loading();
                    await Future.delayed(const Duration(milliseconds: 160));
                    controller.success();
                  onCategorySelected?.call(category);

                    controller.reset();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
