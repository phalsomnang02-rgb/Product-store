// state_provider.dart
import 'package:flutter/material.dart';
import 'package:form_widgets/count_app.dart';
import 'package:form_widgets/counter_logic.dart';
import 'package:form_widgets/gridstyel_logic.dart';
import 'package:form_widgets/theme_logic.dart';
import 'package:provider/provider.dart';

import 'favorites_logic.dart'; // add

Widget stateProvider() {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context) => CounterLogic()),
      ChangeNotifierProvider(create: (context) => ThemeLogic()),
      ChangeNotifierProvider(create: (context) => GridstyleLogic()),
      ChangeNotifierProvider(create: (context) => FavoritesLogic()), // ← add
    ],
    child: CountApp(),
  );
}