import 'package:flutter/material.dart';
import 'package:mypetsjournal/HomeScreen.dart';
import 'package:mypetsjournal/getStarted.dart';
import 'package:mypetsjournal/login.dart';
import 'package:mypetsjournal/profile.dart';
import 'package:mypetsjournal/sign_up.dart';
import 'Forgot_pass.dart';
import 'add_diary.dart';
import 'view_diary.dart';
import 'diary.dart';
import 'petProfile.dart';
import 'weather.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: GetStarted.id,
      routes: {
        GetStarted.id: (context) => const GetStarted(),
        SignUpScreen.id: (context) => const SignUpScreen(),
        LoginScreen.id: (context) => const LoginScreen(),
        ForgotPasswordScreen.id: (context) => const ForgotPasswordScreen(),
        ProfileForm.id: (context) => const ProfileForm(),
        HomeScreen.id: (context) => const HomeScreen(),
        AddDiaryScreen.id: (context) => const AddDiaryScreen(),
        WeatherApp.id: (context) => const WeatherApp()
      },
    );
  }
}