import 'package:acadex/screens/profile_screen.dart';
import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import 'certificate_issue_screen.dart';
import 'document_verification_screen.dart';
import 'home_screen.dart';

class ControllerScreen extends StatefulWidget {
  const ControllerScreen({super.key});

  @override
  State<ControllerScreen> createState() => _ControllerScreenState();
}

class _ControllerScreenState extends State<ControllerScreen> {
  int activeIndex = 0;

  final List<IconData> iconList = [
    Icons.home,
    Icons.document_scanner_outlined,
    Icons.edit_document,
    Icons.person,
  ];

  final List<Widget> screenList = [
    HomeScreen(),
    DocumentVerificationScreen(),
    CertificateIssueScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: activeIndex,
        children: screenList,
      ),
      bottomNavigationBar: AnimatedBottomNavigationBar(
        icons: iconList,
        gapLocation: GapLocation.center,
        notchSmoothness: NotchSmoothness.verySmoothEdge,
        leftCornerRadius: 25.sp,
        rightCornerRadius: 25.sp,
        activeIndex: activeIndex,
        onTap: (index) {
          setState(() {
            activeIndex = index;
          });
        },
      ),
    );
  }
}
