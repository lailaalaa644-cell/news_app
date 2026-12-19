

import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/gen/assets.gen.dart';
import 'package:news_app/core/l10n/app_localizations.dart';
import 'package:news_app/core/theme/app_colors.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return AppBar(
      iconTheme: IconThemeData(
        color: AppColors.getIconColor(context),
      ),
      title: Center(
        child: Text(
          appLocalization.home,
          style: textTheme.titleLarge!.copyWith(
            color: AppColors.getMainTextColor(context),
          ),
        ),
      ),
      actions: [
        Assets.icons.search.image(
          color: AppColors.getIconColor(context),
        ),
        const SizedBox(width: 16),
      ],
    );
  }
}
