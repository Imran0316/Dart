import 'package:e_comm/utils/app-constant.dart' show AppConstant;
import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Size = MediaQuery.of(context).size;
    return Scaffold(
        backgroundColor: AppConstant.appSecondaryColor,
    );
  }
}