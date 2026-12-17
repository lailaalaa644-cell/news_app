import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/l10n/app_localizations.dart';

class Home extends StatelessWidget {
  const new({super.key});

  @override

  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(leading: Drawer(), title: Text(appLocalization!.home)),
    );
  }
}
