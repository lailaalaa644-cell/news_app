
import 'package:material_ui/material_ui.dart';
import 'package:news_app/features/home/data/models/category_model.dart';
import 'package:news_app/features/home/presenter/screens/category_list_view.dart';
import 'package:news_app/features/home/presenter/screens/selected_categorie_view.dart';
import 'package:news_app/features/home/presenter/widgets/app_bar_widget.dart';
import 'package:news_app/features/home/presenter/widgets/drawer.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  CategoryModel? selectedCategorie;

  void _onCategoryTap(CategoryModel data) {
    setState(() {
      selectedCategorie = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(
        onTap: () {
          Navigator.pop(context);
          setState(() {
            selectedCategorie = null;
          });
        },
      ),
      appBar: AppBarWidget(selectedCategory: selectedCategorie),
      body: selectedCategorie != null
          ? SelectedCategorieView(selectedCategory: selectedCategorie)
          : CategoryListView(onCategorySelected: _onCategoryTap),
    );
  }


}
