import 'package:airbnb_cybersoft/models/user_model.dart';
import 'package:airbnb_cybersoft/providers/auth_provider.dart';
import 'package:airbnb_cybersoft/providers/user_provider.dart';
import 'package:airbnb_cybersoft/screens/profile/widgets/edit_bottom_sheet.dart';
import 'package:airbnb_cybersoft/screens/profile/widgets/user_avatar.dart';
import 'package:airbnb_cybersoft/utils/constant.dart';
import 'package:airbnb_cybersoft/screens/shared_widget/divider_widget.dart';
import 'package:airbnb_cybersoft/utils/secure_storage.dart';
import 'package:airbnb_cybersoft/screens/shared_widget/svg_icon.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileDetailScreen extends StatefulWidget {
  const ProfileDetailScreen({super.key, this.popOnLogout = true});
  final bool popOnLogout;

  @override
  State<ProfileDetailScreen> createState() => _ProfileDetailScreenState();
}

class _ProfileDetailScreenState extends State<ProfileDetailScreen> {
  ThongTinNguoiDung? user;
  String dateTime = '';
  bool _isLoggingOut = false;

  @override
  void initState() {
    _fetchUser();
    super.initState();
  }

  Future<void> _fetchUser() async {
    final userProvider = context.read<UserProvider>();
    try {
      final result = await userProvider.getUserInfo(id: userProvider.user.id!);
      if (!mounted) return;
      setState(() {
        user = result.user;
        dateTime = DateTime.parse(result.dateTime).year.toString();
      });
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.toString())));
      }
    }
  }

  Future<void> _logout() async {
    if (_isLoggingOut) return;

    final authProvider = context.read<AuthProvider>();

    setState(() => _isLoggingOut = true);
    try {
      await clearToken();
      await clearUserInfo();
      if (!mounted) return;
      if (widget.popOnLogout) Navigator.of(context).pop();
      authProvider.setLogout();
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.toString())));
      }
    } finally {
      if (mounted) {
        setState(() => _isLoggingOut = false);
      }
    }
  }

  void _showEditBottomSheet(BuildContext context) {
    showModalBottomSheet(
      isScrollControlled: true,
      useSafeArea: true,
      context: context,
      builder: (context) {
        final screenHeight = MediaQuery.sizeOf(context).height;
        final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
        return SizedBox(
          height: screenHeight,
          child: Padding(
            padding: EdgeInsets.only(bottom: bottomInset),
            child: EditBottomSheet(user: user!),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();
    final user = userProvider.user;
    return Scaffold(
      appBar: _appBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsetsGeometry.all(16),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                _header(user),
                const DividerWidget(),
                normalSvgIcon(
                  assetName: 'assets/icons/detail_room_icon/Verification.svg',
                  color: const Color.fromARGB(255, 12, 101, 15),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Identity verification',
                  style: TextStyle(fontSize: titleFontSize, fontWeight: .bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Show others you\'re really you with the \nidentity verification badge',
                ),
                const SizedBox(height: 16),
                OutlinedButton(
                  onPressed: () {},
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Text('Get the badge'),
                  ),
                ),
                const SizedBox(height: 32),
                const Divider(),
                Row(
                  crossAxisAlignment: .start,
                  children: [
                    const Icon(Icons.translate),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          const Text(
                            'Some info is shown in it\'s original language.',
                            maxLines: 2,
                          ),

                          TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(padding: .zero),
                            child: const Text(
                              'Translate',
                              style: TextStyle(decoration: .underline),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                const Text(
                  'Matt confirmed',
                  style: TextStyle(fontSize: titleFontSize, fontWeight: .bold),
                ),
                const SizedBox(height: 16),
                if (user.phone != 'string')
                  const Row(
                    children: [
                      Icon(Icons.done),
                      SizedBox(width: 16),
                      Text('Phone number'),
                    ],
                  ),
                const SizedBox(height: 4),
                if (user.email != 'string')
                  const Row(
                    children: [
                      Icon(Icons.done),
                      SizedBox(width: 16),
                      Text('Email address'),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Column _header(ThongTinNguoiDung user) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        UserAvatar(user: user, avtRadius: 65),
        const SizedBox(height: 16),
        Text(
          user.name,
          style: const TextStyle(fontSize: headerFontSized, fontWeight: .bold),
        ),
        const SizedBox(height: 8),
        Text('Joined in $dateTime'),
      ],
    );
  }

  AppBar _appBar() {
    return AppBar(
      leading: (widget.popOnLogout) ? const BackButton() : null,
      actions: [
        TextButton(
          onPressed: () {
            _showEditBottomSheet(context);
          },
          child: const Text(
            'Edit',
            style: TextStyle(decoration: .underline, color: Colors.black),
          ),
        ),
        TextButton(
          onPressed: _isLoggingOut ? null : _logout,
          child: const Text(
            'Log out',
            style: TextStyle(decoration: .underline, color: Colors.black),
          ),
        ),
      ],
      actionsPadding: EdgeInsets.only(right: 8),
    );
  }
}
