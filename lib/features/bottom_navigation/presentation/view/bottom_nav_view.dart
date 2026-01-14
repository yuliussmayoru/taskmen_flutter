import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:taskmen/features/home/presentation/view/home_view.dart';
import 'package:taskmen/features/settings/presentation/views/settings_view.dart';

import '../../../../app/themes/color.dart';
import '../widgets/bottom_nav_item.dart';

class BottomNavView extends StatelessWidget {
  const BottomNavView({super.key});

  @override
  Widget build(BuildContext context) {
    return const BottomNavPage();
  }
}

class BottomNavPage extends StatefulWidget {
  const BottomNavPage({super.key});

  @override
  State<BottomNavPage> createState() => _BottomNavPageState();
}

class _BottomNavPageState extends State<BottomNavPage> {
  final bottomNavItem = [
    BottomNavigationBarItem(
      icon: Padding(
        padding: EdgeInsets.only(bottom: 5.h),
        child: SvgPicture.asset('assets/icons/ic_home.svg'),
      ),
      label: 'Home',
      activeIcon: Padding(
        padding: EdgeInsets.only(bottom: 5.h),
        child: SvgPicture.asset('assets/icons/ic_home_active.svg'),
      ),
    ),
    // Add an empty BottomNavigationBarItem as a gap
    BottomNavigationBarItem(
      icon: Container(), // Use an empty container for the gap
      label: '', // Empty label for the gap item
      activeIcon: Container(), // Use an empty container for the gap
    ),
    BottomNavigationBarItem(
      icon: Padding(
        padding: EdgeInsets.only(bottom: 5.h),
        child: SvgPicture.asset('assets/icons/ic_settings.svg'),
      ),
      label: 'Settings',
      activeIcon: Padding(
        padding: EdgeInsets.only(bottom: 5.h),
        child: SvgPicture.asset('assets/icons/ic_settings_active.svg'),
      ),
    ),
  ];

  int _selectedIndex = 0;
  List<bool> isActiveList = [true, false];

  void toggleActive(int index) {
    setState(() {
      isActiveList = isActiveList.map((isActive) => false).toList();
      isActiveList[index] = true;
      _selectedIndex = index;
    });
  }

  final List<Widget> pages = <Widget>[
    const HomeView(),
    const SettingsView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages.elementAt(_selectedIndex),
      bottomNavigationBar: Theme(
        data: ThemeData(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent),
        child: Container(
            height: 80.h,
            padding: EdgeInsets.only(top: 8.h),
            color: kWhite,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                NavItem(
                  setActive: () => toggleActive(0),
                  isActive: isActiveList[0],
                  activeIcon: 'assets/icons/ic_home_active.svg',
                  inactiveIcon: 'assets/icons/ic_home.svg',
                  label: 'Beranda',
                ),
                SizedBox(width: 64.w),
                NavItem(
                  setActive: () => toggleActive(1),
                  isActive: isActiveList[1],
                  activeIcon: 'assets/icons/ic_settings_active.svg',
                  inactiveIcon: 'assets/icons/ic_settings.svg',
                  label: 'Pengaturan',
                ),
              ],
            )),
      ),
    );
  }
}
