import 'dart:async';

import 'package:flutter/material.dart';
import 'package:parkir/screen/login_screen.dart';

import '../../../util/dimensions.dart';
import '../../../util/styles.dart';

class SplashScrren extends StatefulWidget {
  const SplashScrren({Key? key}) : super(key: key);

  @override
  State<SplashScrren> createState() => _SplashScrrenState();
}

class _SplashScrrenState extends State<SplashScrren> {
  @override
  void initState() {
    super.initState();
    startTimer();
  }

  startTimer() {
    Timer(const Duration(seconds: 1), () async {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (c) => const LoginScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 43, 43, 48),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(
            Dimensions.PADDING_SIZE_EXTRA_LARGE,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Image.asset(
              //   Images.logo,
              //   width: MediaQuery.of(context).size.height * 23 / 100,
              // ),
              const SizedBox(
                height: Dimensions.PADDING_SIZE_LARGE,
              ),
              Text(
                'Parking Sini',
                style: fredokaoneoRegular.copyWith(
                  fontSize: Dimensions.FONT_SIZE_EXTRA_LARGE,
                  color: Theme.of(context).cardColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
