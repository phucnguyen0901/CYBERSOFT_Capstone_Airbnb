import 'package:airbnb_cybersoft/models/user_model.dart';
import 'package:airbnb_cybersoft/providers/user_provider.dart';
import 'package:airbnb_cybersoft/screens/profile/screens/profile_detail_screen.dart';
import 'package:airbnb_cybersoft/screens/profile/widgets/activity_grid_view.dart';
import 'package:airbnb_cybersoft/screens/profile/widgets/activity_list_view.dart';
import 'package:airbnb_cybersoft/screens/profile/widgets/user_avatar.dart';
import 'package:airbnb_cybersoft/utils/constant.dart';
import 'package:airbnb_cybersoft/screens/shared_widget/divider_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreen();
}

class _ProfileScreen extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;
    var currentWidth = MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: (currentWidth < 650)
          ? _compactView(user)
          : _largeView(currentWidth),
    );
  }

  SafeArea _largeView(double currentWidth) {
    return SafeArea(
      child: Row(
        children: [
          Expanded(
            flex: (currentWidth > 1000) ? 2 : 4,
            child: ProfileDetailScreen(popOnLogout: false),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 4,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  _activityTag(paddingTop: 16),
                  (currentWidth / 2 < 500)
                      ? ActivityListView()
                      : ActivityGridView(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  SafeArea _compactView(ThongTinNguoiDung user) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: .start,
          children: [
            const SizedBox(height: 16),
            _header(user),
            const DividerWidget(),
            _activityTag(),
            const SizedBox(height: 16),
            ActivityListView(),
          ],
        ),
      ),
    );
  }

  Column _activityTag({double paddingTop = 0}) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 16, top: paddingTop),
          child: Text('Activity', style: TextStyle(fontSize: titleFontSize)),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Text(
            'Your most recent activities',
            style: TextStyle(color: Colors.grey),
          ),
        ),
      ],
    );
  }

  Widget _header(ThongTinNguoiDung user) {
    return Padding(
      padding: const EdgeInsetsGeometry.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          const SizedBox(height: 16),
          UserAvatar(user: user),
          const SizedBox(height: 16),
          Text(
            user.name,
            style: const TextStyle(
              fontSize: headerFontSized,
              fontWeight: .bold,
            ),
          ),
          const SizedBox(height: 8),
          TextButton(
            style: TextButton.styleFrom(padding: EdgeInsets.zero),
            child: const Text(
              'View profile',
              style: TextStyle(
                decoration: .underline,
                color: Colors.black,
                fontSize: 16,
              ),
            ),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const ProfileDetailScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
