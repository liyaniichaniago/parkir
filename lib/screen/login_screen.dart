// ignore_for_file: avoid_print, use_build_context_synchronously

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:flutter/services.dart';
import 'package:parkir/navigator/navigator_screen.dart';
import 'package:parkir/screen/register_screen.dart';
import 'package:parkir/services/auth_service.dart';
import 'package:parkir/widget/textfil.dart';
import 'package:provider/provider.dart';
import '../providers/get_token.dart';
import '../util/dimensions.dart';
import '../util/styles.dart';
import '../widget/custom_button.dart';
import '../widget/password_textfiled.dart';
import 'have_account.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
final GlobalKey<ScaffoldMessengerState> _scaffoldKey =
    GlobalKey<ScaffoldMessengerState>();

class _LoginScreenState extends State<LoginScreen> {
  late String email;
  late String password;
  bool isLoading = false;

  void _login() async {
    try {
      final response = await AuthService().login(email, password);
      // Proses respons sesuai kebutuhan Anda
      final message = response.data["message"];
      final token = response.data["token"];
      final name = response.data["data"]["name"];
      final userId = response.data["data"]["id"];
      final emailData = response.data["data"]["email"];
      final noHp = response.data["data"]["no_hp"];

      if (message == "Success Register") {
        Provider.of<TokenProvider>(context, listen: false)
            .setToken(userId, token, name, emailData, noHp);

        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return NavigatorScreen();
        }));
      }
    } catch (e) {
      // Tangani error, misalnya menampilkan pesan kesalahan
      print('Login failed: $e');
    }
  }

  void validation() async {
    final FormState form = _formKey.currentState!;
    if (form.validate()) {
      try {
        setState(() {
          isLoading = true;
        });

        UserCredential userCredential =
            await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: email,
          password: password,
        );
        print(userCredential.user!.uid);
        // Login berhasil, lanjutkan ke halaman berikutnya
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const NavigatorScreen(),
          ),
        );
      } on FirebaseAuthException catch (e) {
        if (e.code == 'wrong-password') {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Password Salah'),
              content: const Text('Password Salah Coba lagi'),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('OK'),
                ),
              ],
            ),
          );
        } else {
          // Other FirebaseAuthException occurred
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Password Gagal'),
              content: Text(e.message ?? 'An error occurred.'),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('OK'),
                ),
              ],
            ),
          );
        }
      } on PlatformException catch (e) {
        setState(() {
          isLoading = false;
        });
        // Other PlatformException occurred
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Error'),
            content: Text(e.message ?? 'An error occurred.'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('OK'),
              ),
            ],
          ),
        );
      }
    } else {
      print("No");
    }
  }

  Widget _textHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Log-in",
          style: robotoBlack.copyWith(
            fontSize: Dimensions.FONT_SIZE_OVER2_LARGE,
            color: const Color.fromARGB(255, 43, 43, 48),
          ),
        ),
      ],
    );
  }

  Widget _allCustomTextfilled() {
    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: const [
              Text("Email"),
            ],
          ),
          TextFil(
            keyboardType: TextInputType.emailAddress,
            hintText: "Email",
            labelText: "Email",
            validate: (value) {
              if (value == null || value.isEmpty) {
                return 'This field is required';
              }
              if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
                return "Please enter a valid email address";
              }
              return null;
            },
            onChanged: (value) {
              setState(() {
                email = value;
              });
            },
          ),
          const SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: const [
              Text("Password"),
            ],
          ),
          PasswordTextField(
            hintText: "Masukan Password",
            labelText: "password",
            onChanged: (value) {
              setState(() {
                password = value;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _customButtonLogin() {
    return CustomButton(
      // onPressed: validation,
      onPressed: _login,
      textButton: 'Masuk',
    );
  }

  Widget _regisAccount() {
    return RegisAcc(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const RegisterScreen(),
          ),
        );
      },
      whichAcc: 'Tidak Punya Akun? ',
      textName: 'Daftar',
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
              _textHeader(),
              const SizedBox(
                height: 50,
              ),
              _allCustomTextfilled(),
              const SizedBox(
                height: 20,
              ),
              _customButtonLogin(),
              const SizedBox(
                height: 30,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _regisAccount(),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
