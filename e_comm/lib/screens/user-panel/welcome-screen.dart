import 'package:e_comm/utils/app-constant.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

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
          style: TextStyle(color: AppConstant.appTextColor, fontSize: 16.0),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: isLandscape
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Lottie.asset(
                          'assets/images/splash-icon.json',
                          height: size.height * 0.7,
                        ),
                      ),
                      Expanded(child: _buildContent(size)),
                    ],
                  )
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Lottie.asset(
                        'assets/images/splash-icon.json',
                        height: size.height * 0.7,
                      ),
                      _buildContent(size),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(Size size) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 20.0),
        Text(
          "Happy Shopping",
          style: TextStyle(
            fontSize: 18.0,
            fontWeight: FontWeight.bold,
            color: AppConstant.appMainColor,
          ),
        ),
        SizedBox(height: size.height * 0.05),
      ],
    );
  }
}
