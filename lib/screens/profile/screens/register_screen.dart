// import 'package:airbnb_cybersoft/models/login_model.dart';
import 'package:airbnb_cybersoft/providers/auth_provider.dart';
import 'package:airbnb_cybersoft/providers/user_provider.dart';
import 'package:airbnb_cybersoft/screens/profile/widgets/auth_bottom_sheet.dart';
import 'package:airbnb_cybersoft/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  void _bottomSheetModal(BuildContext context, AuthMode mode) {
    showModalBottomSheet<void>(
      useSafeArea: true,
      isScrollControlled: true,
      context: context,
      builder: (sheetContext) {
        final screenHeight = MediaQuery.sizeOf(sheetContext).height;
        final bottomPadding = MediaQuery.viewInsetsOf(sheetContext).bottom;
        return Padding(
          padding: EdgeInsets.only(bottom: bottomPadding),
          child: SizedBox(
            height: screenHeight,
            child: AuthBottomSheet(
              mode: mode,
              onSubmit: (data) {
                return _handleAuth(context, data);
              },
            ),
          ),
        );
      },
    );
  }

  Future<void> _handleAuth(BuildContext context, AuthFormData data) async {
    final authProvider = context.read<AuthProvider>();
    final userProvider = context.read<UserProvider>();

    final session = switch (data.mode) {
      AuthMode.signIn => await authProvider.signIn(
        email: data.email,
        password: data.password,
      ),
      AuthMode.signUp => await authProvider.signUp(
        name: data.name,
        email: data.email,
        password: data.password,
        phone: data.phone,
      ),
    };

    userProvider.loadUser(session.user);
    authProvider.setLogin(session.token);
  }

  @override
  Widget build(BuildContext context) {
    var currentWidth = MediaQuery.sizeOf(context).width;
    return Scaffold(
      backgroundColor: primaryColor,
      body: (currentWidth < 650) ? _compactView(context) : _largeView(context),
    );
  }

  Row _largeView(BuildContext context) {
    return Row(
      children: [
        Expanded(flex: 2, child: _appImage(aspectRatio: 3 / 4)),
        Expanded(
          flex: 3,
          child: SafeArea(
            left: false,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: ClipRRect(
                borderRadius: .circular(32),
                child: _screenContent(context),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Column _compactView(BuildContext context) => Column(
    children: [
      _appImage(),
      Expanded(child: _screenContent(context)),
    ],
  );

  Widget _screenContent(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: .circular(32),
          topRight: .circular(32),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: .center,
          children: [
            // const SizedBox(height: 48),
            const Text('Welcome to', style: TextStyle(fontSize: titleFontSize)),
            const Text(
              'Airbnb Cybersoft',
              style: TextStyle(
                fontSize: headerFontSized,
                fontWeight: .bold,
                // color: primaryColor,
              ),
            ),
            const SizedBox(height: 48),
            InkWell(
              onTap: () {
                _bottomSheetModal(context, AuthMode.signIn);
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: primaryColor),
                  color: primaryColor,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
                child: const Text(
                  'Sign in to continue',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: .bold,
                  ),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 80, vertical: 8),
              child: Divider(),
            ),
            const Text(
              'Don\'t have an account?',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            InkWell(
              onTap: () {
                _bottomSheetModal(context, AuthMode.signUp);
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
                child: const Text(
                  'Sign up for today',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: .bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  AspectRatio _appImage({double aspectRatio = 3 / 2}) {
    return AspectRatio(
      aspectRatio: aspectRatio,
      child: Padding(
        padding: const EdgeInsets.all(64),
        child: SvgPicture.asset(
          'assets/icons/navbar_icon/app_icon.svg',
          colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
        ),
      ),
    );
  }
}
