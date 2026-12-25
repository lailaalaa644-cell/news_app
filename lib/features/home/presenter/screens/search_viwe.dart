import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/gen/assets.gen.dart';
import 'package:news_app/core/l10n/app_localizations.dart';
import 'package:news_app/core/network/http_requests_services.dart';
import 'package:news_app/core/theme/app_colors.dart';

import 'package:news_app/features/home/presenter/widgets/custom_contener.dart';

class SearchViwe extends StatefulWidget {
  const new({super.key});

  @override
  State<SearchViwe> createState() => _SearchViweState();
}

class _SearchViweState extends State<SearchViwe> {
  final _controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          spacing: 16,
          children: [
            TextField(
              cursorColor: AppColors.getMainTextColor(context),
              controller: _controller,
              onChanged: (value) {
                setState(() {});
              },
              style: TextStyle(
                fontSize: 22,
                color: AppColors.getMainTextColor(context),
              ),
              decoration: InputDecoration(
                hintText: appLocalization.search,
                hintStyle: TextStyle(
                  fontSize: 22,
                  color: AppColors.getMainTextColor(context),
                ),
                prefixIcon: Padding(
                  padding: EdgeInsets.only(left: 16, right: 10),
                  child: Assets.icons.search.image(
                    height: 28,
                    color: AppColors.getMainTextColor(context),
                  ),
                ),
                prefixIconConstraints: const BoxConstraints(minWidth: 0),
                suffixIcon: IconButton(
                  icon: Assets.icons.close.svg(
                    height: 28,
                    color: AppColors.getMainTextColor(context),
                  ),
                  onPressed: () {
                    _controller.clear();
                  },
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 18),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(
                    color: AppColors.getMainTextColor(context),
                    width: 1.2,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(
                    color: AppColors.getMainTextColor(context),
                    width: 1.2,
                  ),
                ),
              ),
            ),
            Expanded(
              child: FutureBuilder(
                future: HttpRequestsServices.search(_controller.text),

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
                  final articals = snapshot.data!;
                  return ListView.separated(
                    itemBuilder: (context, index) =>
                        CustomContener(articleData: articals[index]),
                    separatorBuilder: (context, index) => SizedBox(height: 16),
                    itemCount: articals.length,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
