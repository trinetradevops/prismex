import 'package:flutter/material.dart';
import 'package:prismex/splash.dart';
import 'package:provider/provider.dart';
import 'views/reels_page.dart';
import 'controllers/reels_controller.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ReelsController())],
      child: MaterialApp(
        title: 'PrismEx',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.orange,
          useMaterial3: true,
          fontFamily: 'Inter',
        ),
        home: const SplashScreen(),
      ),
    );
  }
}
