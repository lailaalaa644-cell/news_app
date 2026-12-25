import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:news_app/features/home/data/models/source_data.dart';

class TabBarItem extends StatelessWidget {
  const new({super.key,required this.sourceData});
  final SourceData sourceData;
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Text(
      sourceData.name,
      style: textTheme.titleLarge?.copyWith(
        fontSize: 16,
        color: AppColors.getMainTextColor(context),
      ),
    );
  }
}
