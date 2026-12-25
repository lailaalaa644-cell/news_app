import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart' hide showModalBottomSheet, Theme;
import 'package:flutter/widgets.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:material_ui/material_ui.dart' show Theme, showModalBottomSheet;
import 'package:news_app/core/l10n/app_localizations.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:news_app/features/home/data/models/article_data.dart';
import 'package:news_app/features/home/presenter/widgets/web_view_padge.dart';
import 'package:lottie/lottie.dart';

class CustomContener extends StatelessWidget {
  final ArticleData articleData;
  const new({super.key, required this.articleData});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final appLocalization = AppLocalizations.of(context)!;
    return Bounceable(
      onTap: () {
        showModalBottomSheet<void>(
          backgroundColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          context: context,
          builder: (BuildContext context) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: AppColors.getIconColor(context),
                ),
                padding: EdgeInsets.all(8),
                height: 400,
                width: 350,

                child: Column(
                  spacing: 8,
                  mainAxisAlignment: .center,
                  mainAxisSize: .min,
                  children: [
                    CachedNetworkImage(
                      imageUrl: articleData.urlToImge,
                      imageBuilder: (context, imageProvider) => Container(
                        height: 200,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: AppColors.borderDarkColor,
                          image: DecorationImage(
                            image: imageProvider,
                            fit: .cover,
                          ),
                        ),
                      ),
                      placeholder: (context, url) => Center(
                        child: SizedBox(
                          height: 200,
                          width: double.infinity,
                          child: LottieBuilder.asset(
                            "assets/lottie/loading.json",
                          ),
                        ),
                      ),
                      errorWidget: (context, url, error) => SizedBox(
                        height: 200,
                        width: double.infinity,
                        child: Icon(Icons.error, size: 45),
                      ),
                    ),
                    Text(
                      articleData.description,
                      maxLines: 3,
                      style: textTheme.titleLarge?.copyWith(
                        fontSize: 14,
                        color: AppColors.getInputColor(context),
                      ),
                    ),
                    Spacer(),
                    Bounceable(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                WebViewPadge(url: articleData.url),
                          ),
                        );
                      },
                      child: Container(
                        alignment: Alignment.center,
                        height: 55,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: AppColors.getInputColor(context),
                        ),
                        child: Text(
                          appLocalization.viewFullArticle,
                          style: textTheme.headlineSmall?.copyWith(
                            fontSize: 16,
                            color: AppColors.getIconColor(context),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
      child: Container(
        padding: EdgeInsets.all(8),

        width: double.infinity,
        height: 320,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.getPrimaryColor(context)),
        ),
        child: Column(
          spacing: 8,
          children: [
            CachedNetworkImage(
              imageUrl: articleData.urlToImge,
              imageBuilder: (context, imageProvider) => Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: AppColors.borderDarkColor,
                  image: DecorationImage(image: imageProvider, fit: .cover),
                ),
              ),
              placeholder: (context, url) => Center(
                child: SizedBox(
                  height: 200,
                  width: double.infinity,
                  child:  LottieBuilder.asset(
                            "assets/lottie/loading.json",
                          ),
                ),
              ),
              errorWidget: (context, url, error) => SizedBox(
                height: 200,
                width: double.infinity,
                child: Icon(Icons.error, size: 45),
              ),
            ),

            Text(
              articleData.title,
              maxLines: 2,
              overflow: .ellipsis,
              style: textTheme.headlineSmall?.copyWith(
                fontSize: 16,
                color: AppColors.getMainTextColor(context),
              ),
            ),
            Row(
              spacing: 8,
              children: [
                Expanded(
                  child: Text(
                    "By :${articleData.author}",
                    maxLines: 2,
                    overflow: .ellipsis,
                    style: textTheme.titleLarge?.copyWith(
                      fontSize: 12,
                      color: AppColors.mutedIconColor,
                    ),
                  ),
                ),
               
                Text(
                  articleData.publishedAt,
                  style: textTheme.titleLarge?.copyWith(
                    fontSize: 12,
                    color: AppColors.mutedIconColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
