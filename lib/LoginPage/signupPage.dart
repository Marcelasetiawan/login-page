import './passwordField.dart';
import 'package:flutter/material.dart';
import './signupButton.dart';
import '../Animation/FadeAnimation.dart';

class SignupPage extends StatefulWidget {
  @override
  _SignupPageState createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;
    final screenHeight = screenSize.height;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.08,
        vertical: screenHeight * 0.02,
      ),
      child: Column(
        children: <Widget>[
          FadeAnimation(
            0.5,
            Container(
              padding: EdgeInsets.all(screenWidth * 0.015),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Color.fromRGBO(143, 148, 251, .2),
                    blurRadius: 20.0,
                    offset: Offset(0, 10),
                  )
                ],
              ),
              child: Column(
                children: <Widget>[
                  Container(
                    padding: EdgeInsets.all(screenWidth * 0.02),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: Colors.grey.shade100,
                        ),
                      ),
                    ),
                    child: Column(
                      children: <Widget>[
                        _buildTextField("First Name"),
                        _buildTextField("Last Name"),
                        _buildTextField("Email address",
                            inputType: TextInputType.emailAddress),
                        _buildTextField("Phone Number",
                            inputType: TextInputType.phone),
                        PasswordField(),
                        PasswordField(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: screenHeight * 0.04),
          SignupButton(),
        ],
      ),
    );
  }

  Widget _buildTextField(String hintText, {TextInputType inputType = TextInputType.text}) {
    return TextField(
      keyboardType: inputType,
      cursorColor: Colors.purpleAccent,
      style: TextStyle(
        color: Color.fromRGBO(143, 148, 251, 1),
      ),
      decoration: InputDecoration(
        border: InputBorder.none,
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey[400]),
      ),
    );
  }
}
