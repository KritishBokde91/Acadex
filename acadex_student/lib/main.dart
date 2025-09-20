import 'package:acadex_student/core/utils/colors.dart';
import 'package:acadex_student/screens/student_controller_screen.dart';
import 'package:acadex_student/screens/wallet_setup_screen.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

void main() {
  runApp(const AcadexStudent());
}

class AcadexStudent extends StatelessWidget {
  const AcadexStudent({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) {
        return MaterialApp(
          title: 'Acadex Student App',
          theme: ThemeData(
            scaffoldBackgroundColor: AppColors.scaffoldBackground
          ),
          debugShowCheckedModeBanner: false,
          home: const StudentControllerScreen(),
          routes: {
            '/wallet-setup': (context) => const WalletSetupScreen(),
          },
        );
      }
    );
  }
}
