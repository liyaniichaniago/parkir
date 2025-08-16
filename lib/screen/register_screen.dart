// ignore_for_file: avoid_print

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:flutter/services.dart';
import 'package:parkir/navigator/navigator_screen.dart';
import 'package:parkir/screen/login_screen.dart';
import 'package:parkir/services/auth_service.dart';

import '../util/dimensions.dart';
import '../util/styles.dart';
import '../widget/custom_button.dart';
import '../widget/password_textfiled.dart';
import '../widget/textfil.dart';
import 'have_account.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
final GlobalKey<ScaffoldMessengerState> _scaffoldKey =
    GlobalKey<ScaffoldMessengerState>();

class _RegisterScreenState extends State<RegisterScreen> {
  late String email;
  late String password;
  late String name = '';
  late String nope = '';
  bool? isChecked = false;
  bool? isLoading = false;

  void validation() async {
    final FormState form = _formKey.currentState!;
    if (form.validate()) {
      setState(() {
        isLoading = true;
      });
    } else {
      print("No");
    }
  }

  Widget _textHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          "Sign-up",
          style: fredokaoneoRegular.copyWith(
            fontSize: Dimensions.FONT_SIZE_OVER2_LARGE,
            color: Theme.of(context).canvasColor,
          ),
        ),
      ],
    );
  }

  Widget _buildAllTextFromFiled() {
    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: const [
              Text("Nama"),
            ],
          ),
          TextFil(
            hintText: "Nama",
            labelText: "Nama",
            validate: (value) {
              if (value == null || value.isEmpty) {
                return 'Nama is required';
              }
              return null;
            },
            onChanged: (value) {
              setState(() {
                name = value;
              });
            },
          ),
          const SizedBox(
            height: 15,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: const [
              Text("Gmail"),
            ],
          ),
          TextFil(
            keyboardType: TextInputType.emailAddress,
            hintText: "Email",
            labelText: "Gmail",
            validate: (value) {
              // Check if this field is empty
              if (value == null || value.isEmpty) {
                return 'This field is required';
              }

              // using regular expression
              if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
                return "Please enter a valid email address";
              }

              // the email is valid
              return null;
            },
            onChanged: (value) {
              setState(() {
                email = value;
              });
            },
          ),
          const SizedBox(
            height: 15,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: const [
              Text("Nomor Hp"),
            ],
          ),
          TextFil(
            keyboardType: TextInputType.number,
            hintText: "Nomer Hp",
            labelText: "Nomer Hp",
            validate: (value) {
              if (value == null || value.isEmpty) {
                return 'Nomer is required';
              } else if (value.length < 11) {
                return 'Nomer Terlalu Pendek';
              }
              return null;
            },
            onChanged: (value) {
              setState(() {
                nope = value;
              });
            },
          ),
          const SizedBox(
            height: 15,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: const [
              Text("Password"),
            ],
          ),
          PasswordTextField(
            hintText: "Password",
            labelText: "Password",
            onChanged: (value) {
              setState(() {
                password = value;
              });
            },
          ),
          const SizedBox(
            height: 20,
          ),
        ],
      ),
    );
  }

  Widget _buttonCustom() {
    return CustomButton(
      onPressed: () async {
        final FormState form = _formKey.currentState!;
        if (form.validate()) {
          final navigator = Navigator.of(context);
          await AuthService().register(name, email, nope, password);
          navigator.push(MaterialPageRoute(builder: (context) {
            return LoginScreen();
          }));
        } else {
          print("No");
        }
      },
      textButton: 'Buat Akun',
    );
  }

  Widget _regisAccount() {
    return RegisAcc(
      onPressed: () {
        Navigator.pop(context);
      },
      whichAcc: 'Sudah Punya Akun? ',
      textName: 'Login',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      key: _scaffoldKey,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(Dimensions.PADDING_SIZE_EXTRA_LARGE),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: _textHeader()),
              const SizedBox(
                height: 40,
              ),
              _buildAllTextFromFiled(),
              const SizedBox(
                height: 20,
              ),
              _buttonCustom(),
              const SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _regisAccount(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
