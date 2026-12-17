import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/gen/assets.gen.dart';
import 'package:news_app/core/provider/setting_provider.dart';
import 'package:news_app/core/routes/app_route_name.dart';
import 'package:provider/provider.dart';

class Splash extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SettingProvider>(context);
    Future.delayed(Duration(seconds: 3), () {
      Navigator.of(context)
          .pushNamedAndRemoveUntil(AppRouteName.home, (route) => false);
    });
    return SafeArea(
      child: Scaffold(
        body: Center(
          child: provider.isDarkMode()
              ? Assets.imgs.splashDart.image()
              : Assets.imgs.splashLight.image(),
        ),
      ),
    );
  }
}
