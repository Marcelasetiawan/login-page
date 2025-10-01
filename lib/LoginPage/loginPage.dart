import 'package:flutter/material.dart';
import './verificationFields.dart';
import './loginButton.dart';
import './signupPage.dart';
import './loginDecoration.dart';
import '../Animation/FadeAnimation.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _pageLogin = true;

  void _togglePage(bool _switchme) {
    setState(() {
      _pageLogin = _switchme;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;
    final screenHeight = screenSize.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Container(
          width: screenWidth,
          height: screenHeight,
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.08,
            vertical: screenHeight * 0.02,
          ),
          child: Column(
            children: <Widget>[
              LoginDecoration(),
              SizedBox(height: screenHeight * 0.02),
              FadeAnimation(
                0.5,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: _pageLogin
                            ? Color.fromRGBO(143, 148, 251, 1)
                            : Colors.transparent,
                        splashFactory: NoSplash.splashFactory,
                        padding: EdgeInsets.symmetric(
                          horizontal: screenWidth * 0.08,
                          vertical: screenHeight * 0.015,
                        ),
                      ),
                      child: Text(
                        "Login",
                        style: TextStyle(
                          fontSize: screenWidth * 0.045,
                          color: _pageLogin
                              ? Colors.white
                              : Color.fromRGBO(143, 148, 251, 1),
                        ),
                      ),
                      onPressed: () {
                        _togglePage(true);
                      },
                    ),
                    TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: !_pageLogin
                            ? Color.fromRGBO(143, 148, 251, 1)
                            : Colors.transparent,
                        splashFactory: NoSplash.splashFactory,
                        padding: EdgeInsets.symmetric(
                          horizontal: screenWidth * 0.08,
                          vertical: screenHeight * 0.015,
                        ),
                      ),
                      child: Text(
                        "SignUp",
                        style: TextStyle(
                          fontSize: screenWidth * 0.045,
                          color: _pageLogin
                              ? Color.fromRGBO(143, 148, 251, 1)
                              : Colors.white,
                        ),
                      ),
                      onPressed: () {
                        _togglePage(false);
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: screenHeight * 0.02),
              _pageLogin
                  ? Padding(
                padding: EdgeInsets.all(screenWidth * 0.05),
                child: Column(
                  children: <Widget>[
                    VerificationFields(),
                    SizedBox(height: screenHeight * 0.015),
                    FadeAnimation(
                      0.5,
                      Container(
                        alignment: AlignmentDirectional(1.0, 0.0),
                        child: TextButton(
                          style: TextButton.styleFrom(
                            splashFactory: NoSplash.splashFactory,
                            padding: EdgeInsets.zero,
                          ),
                          child: Text(
                            "Forgot Password?",
                            style: TextStyle(
                              fontSize: screenWidth * 0.038,
                              color: Color.fromRGBO(143, 148, 251, 1),
                            ),
                          ),
                          onPressed: () {},
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.02),
                    LoginButton(),
                  ],
                ),
              )
                  : SignupPage()
            ],
          ),
        ),
      ),
    );
  }
}
