import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:todo_app/home%20layout/home_layout.dart';
import 'package:todo_app/shared/components/components.dart';
import 'package:todo_app/shared/constants/constants.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool show = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration.zero,(){
        setState(() {
        show = true;
      });
    });
    
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: lightScreen,
      body: Center(
        child:show? Image.asset('assets/logo.png', width: size.width * 0.5)
            .animate(onComplete: (n){
              navegateTo(context: context, screen: HomeLayout());
            })
            .fadeIn(duration: Duration(milliseconds: 500))
            .fadeOut(
              delay: Duration(milliseconds:1000 ),
              duration: Duration(milliseconds: 700),
            ):SizedBox(),
      ),
    );
  }
}
