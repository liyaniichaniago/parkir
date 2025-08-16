import 'package:flutter/material.dart';
import 'package:parkir/providers/get_token.dart';
import 'package:parkir/screen/splash_screen.dart';
import 'package:parkir/theme/light_theme.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TokenProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        themeMode: ThemeMode.light,
        theme: light,
        home: AuthLogin(),
      ),
    );
  }
}

class AuthLogin extends StatelessWidget {
  AuthLogin({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const SplashScrren();
  }
}
