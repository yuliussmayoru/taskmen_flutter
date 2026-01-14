import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskmen/app/themes/color.dart';
import 'package:taskmen/app/widgets/custom_appbar.dart';
import 'package:taskmen/app/widgets/custom_text_widget.dart';
import 'package:taskmen/core/utils/env_config.dart';
import 'package:taskmen/core/utils/global_definition.dart';
import 'package:taskmen/features/login/presentation/view/login_view.dart';
import 'package:taskmen/injection_container.dart';

import '../../../../app/widgets/custom_dialog_widget.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsPage();
  }
}

class SettingsPage extends StatelessWidget {
  SettingsPage({super.key});

  final prefs = sl<SharedPreferences>();

  Future<dynamic> prefsClear() async {
    prefs.remove(tokenPrefsKey);
    prefs.remove(roleTypePrefsKey);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'Settings'),
      body: Padding(
        padding: EdgeInsets.only(left: 24.w, right: 24.w, top: 24.h),
        child: ListView(
          children: [
            ListTile(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) => ConfirmDialog(
                    message: 'Yakin ingin keluar?',
                    onTapConfirm: () async {
                      await prefsClear();
                      if (context.mounted) {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (_) => const LoginView()),
                          (route) => false,
                        );
                      }
                    },
                    titleConfirmBtn: 'Ya',
                  ),
                );
              },
              shape: kRoundedBorder,
              tileColor: kWhite,
              title: const CustomTextWidget(
                text: 'Keluar',
                weight: FontWeight.w500,
              ),
              leading: const Icon(Icons.logout),
            ),
          ],
        ),
      ),
    );
  }
}
