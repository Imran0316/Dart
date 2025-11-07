import 'package:e_comm/screens/user-panel/sign-up-screen.dart';
import 'package:e_comm/utils/app-constant.dart' show AppConstant;
import 'package:flutter/gestures.dart';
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
          "Welcome To My E-Commerce App",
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
                      Expanded(child: _buildContent(context ,size)),
                    ],
                  )
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Lottie.asset(
                        'assets/images/splash-icon.json',
                        height: size.height * 0.7,
                      ),
                      _buildContent(context, size),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, Size size) {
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

        //Google Button
        _buildButton(
          size,
          icon: Image.asset(
            'assets/images/final-google-logo.png',
            width: size.width * 0.08,
            height: size.height * 0.08,
          ),
          label: "Sign in with Google",
          onPressed: () {
            // Firebase Google Logics
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SignUpScreen()),
            );
          },
          Label: '',
        ),
        SizedBox(height: size.height * 0.03),

        //Email Button
        _buildButton(
          size,
          icon: Icon(Icons.email, color: AppConstant.appTextColor),
          label: "Sign in with Email",
          onPressed: () {
            //Email Base Logic
          },
          Label: '',
        ),
        RichText(
          text: TextSpan(
            text: "Dont Have an Accont? ",
            style: TextStyle(color: AppConstant.appSecondaryColor),
            children: [
              TextSpan(
                text: "Register Now!",
                style: TextStyle(
                  color: Colors.blue,
                  decoration: TextDecoration.underline,
                ),

                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignUpScreen()),
                    );
                  }
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildButton(
    Size size, {
    required Widget icon,
    required String label,
    required VoidCallback onPressed,
    required String Label,
  }) {
    return Material(
      color: Colors.transparent,
      child: Container(
        width: size.width * 0.8,
        height: size.height * 0.08,
        decoration: BoxDecoration(
          color: AppConstant.appSecondaryColor,
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: TextButton.icon(
          icon: icon,
          label: Text(
            label,
            style: TextStyle(color: AppConstant.appTextColor, fontSize: 16.0),
          ),
          onPressed: onPressed,
        ),
      ),
    );
  }
}
