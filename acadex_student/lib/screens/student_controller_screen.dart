import 'package:acadex_student/screens/student_home_screen.dart';
import 'package:acadex_student/screens/student_certificates_screen.dart';
import 'package:acadex_student/screens/student_profile_screen.dart';
import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class StudentControllerScreen extends StatefulWidget {
  const StudentControllerScreen({super.key});

  @override
  State<StudentControllerScreen> createState() => _StudentControllerScreenState();
}

class _StudentControllerScreenState extends State<StudentControllerScreen> {
  int activeIndex = 0;

  final List<IconData> iconList = [
    Icons.home,
    Icons.verified,
    Icons.person,
  ];

  final List<Widget> screenList = [
    const StudentHomeScreen(),
    const StudentCertificatesScreen(),
    const StudentProfileScreen(),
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
        gapLocation: GapLocation.end,
        notchSmoothness: NotchSmoothness.verySmoothEdge,
        leftCornerRadius: 0,
        rightCornerRadius: 0,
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
