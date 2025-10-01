import 'package:flutter/material.dart';
import '../Animation/FadeAnimation.dart';

class LoginDecoration extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      height: screenHeight * 0.3, // 30% dari tinggi layar
      child: Stack(
        children: [
          Positioned(
            child: FadeAnimation(
              1.6,
              Container(
                margin: EdgeInsets.only(top: screenHeight * 0.05),
                child: Center(
                  child: Image.asset(
                    'assets/images/logo.png',
                    height: screenHeight * 0.2, // Ukuran logo proporsional
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
