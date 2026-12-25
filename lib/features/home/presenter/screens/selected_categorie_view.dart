import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/network/http_requests_services.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:news_app/features/home/data/models/article_data.dart';
import 'package:news_app/features/home/data/models/category_model.dart';
import 'package:news_app/features/home/data/models/source_data.dart';
import 'package:news_app/features/home/presenter/widgets/custom_contener.dart';
import 'package:news_app/features/home/presenter/widgets/tab_bar_item.dart';

class SelectedCategorieView extends StatefulWidget {
  const SelectedCategorieView({super.key, this.selectedCategory});

  final CategoryModel? selectedCategory;

  @override
  State<SelectedCategorieView> createState() => _SelectedCategorieViewState();
}

class _SelectedCategorieViewState extends State<SelectedCategorieView> {
  int selectedIndex = 0;
  late final Future<List<SourceData>> sourcesFuture;
  Future<List<ArticleData>?>? articlesFuture;
  @override
  void initState() {
    super.initState();
    sourcesFuture = HttpRequestsServices.getAllSources(
      widget.selectedCategory!.id,
    );
    print('category id: "${widget.selectedCategory!.id}"');
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<SourceData>>(
      future: sourcesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        }
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(child: Text("NO sources Found."));
        }
        final sources = snapshot.data!;

        articlesFuture ??= HttpRequestsServices.getAllArticles(
          sources[selectedIndex].id,
        );
        return DefaultTabController(
          initialIndex: 0,
          length: sources.length,
          child: Column(
            children: [
              TabBar(
                onTap: (index) {
                  setState(() {
                    selectedIndex = index;
                    articlesFuture = HttpRequestsServices.getAllArticles(
                      sources[index].id,
                    );
                  });
                },
                tabAlignment: .start,
                dividerColor: AppColors.getScaffoldColor(context),
                isScrollable: true,
                indicatorWeight: 3,
                // indicatorSize: TabBarIndicatorSize.tab,
                labelColor: AppColors.getMainTextColor(context),
                unselectedLabelColor: AppColors.getMainTextColor(context),
                labelStyle: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
                unselectedLabelStyle: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w400),
                indicatorColor: AppColors.getMainTextColor(context),
                tabs: sources
                    .map((sources) => TabBarItem(sourceData: sources))
                    .toList(),
              ),

              Expanded(
                child: FutureBuilder<List<ArticleData>?>(
                  future: articlesFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    }
                    if (snapshot.hasError) {
                      return Center(child: Text("Error: ${snapshot.error}"));
                    }
                    if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return Center(child: Text("NO sources Found."));
                    }
                    final artical = snapshot.data!;
                    return Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: ListView.separated(
                        itemBuilder: (context, index) =>
                            CustomContener(articleData: artical[index]),
                        separatorBuilder: (context, index) => Gap(16),
                        itemCount: artical.length,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
