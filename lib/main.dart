import 'package:flutter/material.dart';
import 'package:tectok/config/theme/app_theme.dart';
import 'package:provider/provider.dart';
import 'package:tectok/presentation/providers/discover_providers.dart';
import 'package:tectok/presentation/screens/discover/discover_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          lazy: false,
          create: (_) => DiscoverProvider()..loadNextPage(),
        ),
      ],
      child: MaterialApp(
        title: 'Material App',
        theme: AppTheme().getTheme(),
        debugShowCheckedModeBanner: false,
        home: DiscoverScreen(),
      ),
    );
  }
}