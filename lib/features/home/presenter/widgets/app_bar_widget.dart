import 'package:flutter/services.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/gen/assets.gen.dart';
import 'package:news_app/core/l10n/app_localizations.dart';
import 'package:news_app/core/routes/app_route_name.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:news_app/features/home/data/models/category_model.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  AppBarWidget({super.key, this.selectedCategory});
  final CategoryModel? selectedCategory;
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return AppBar(
      surfaceTintColor: Colors.transparent,
      systemOverlayStyle: SystemUiOverlayStyle(
        systemNavigationBarColor: AppColors.getScaffoldColor(context),
        statusBarColor: AppColors.getScaffoldColor(context),
        systemNavigationBarDividerColor: AppColors.getScaffoldColor(context),
      ),
      iconTheme: IconThemeData(color: AppColors.getIconColor(context)),
      title: Center(
        child: Text(
          selectedCategory == null
              ? appLocalization.home
              : selectedCategory!.name,
          style: textTheme.titleLarge!.copyWith(
            color: AppColors.getMainTextColor(context),
          ),
        ),
      ),
      actions: [
        Bounceable(
          onTap: () => Navigator.of(context).pushNamed(AppRouteName.search),
          child: Assets.icons.search.image(
            color: AppColors.getIconColor(context),
          ),
        ),
        const SizedBox(width: 16),
      ],
    );
  }
}
