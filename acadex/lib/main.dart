import 'package:acadex/core/utils/colors.dart';
import 'package:acadex/screens/controller_screen.dart';
import 'package:acadex/screens/wallet_setup_screen.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

void main() {
  runApp(const Acadex());
}

class Acadex extends StatelessWidget {
  const Acadex({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) {
        return MaterialApp(
          title: 'Acadex Decentralized App',
          theme: ThemeData(
            scaffoldBackgroundColor: AppColors.scaffoldBackground
          ),
          debugShowCheckedModeBanner: false,
          home: ControllerScreen(),
          routes: {
            '/wallet-setup': (context) => const WalletSetupScreen(),
          },
        );
      }
    );
  }
}