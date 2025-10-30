import 'package:e_comm/utils/app-constant.dart';
import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isLandscape = size.width > size.height;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppConstant.appMainColor,
        title: Text(
          "Welome To My E-Commerce App",
          style: TextStyle(color: AppConstant.appTextColor, fontSize: 16.0)
        )
      ),
    );
  }
}
