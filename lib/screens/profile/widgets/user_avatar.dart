import 'package:airbnb_cybersoft/models/user_model.dart';
import 'package:flutter/material.dart';

class UserAvatar extends StatelessWidget {
  const UserAvatar({super.key, required this.user, this.avtRadius = 35});

  final ThongTinNguoiDung user;
  final double avtRadius;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: avtRadius,
      backgroundImage: NetworkImage(user.avatar ?? ''),
      onBackgroundImageError: (exception, stackTrace) => Container(
        color: Colors.grey,
        child: const Icon(Icons.image_not_supported),
      ),
    );
  }
}
