// ignore_for_file: camel_case_types, prefer_typing_uninitialized_variables

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class BayarScreen extends StatefulWidget {
  const BayarScreen({Key? key}) : super(key: key);

  @override
  State<BayarScreen> createState() => _BayarScreenState();
}

class _BayarScreenState extends State<BayarScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: const Text("Pemabayaran"),
        actions: const [],
      ),
      body: Center(
        child: LottieBuilder.asset('assets/anim/404.json'),
      ),
    );
  }
}
