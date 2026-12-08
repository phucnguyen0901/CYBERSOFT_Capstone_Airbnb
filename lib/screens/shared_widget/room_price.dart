import 'package:airbnb_cybersoft/models/room_model.dart';
import 'package:airbnb_cybersoft/utils/constant.dart';
import 'package:flutter/material.dart';

class RoomPrice extends StatelessWidget {
  const RoomPrice({
    super.key,
    required this.room,
    this.textColor = primaryColor,
    this.textSize = 16,
  });

  final PhongViewModel room;
  final Color textColor;
  final double textSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.monetization_on_outlined, color: textColor),
        const SizedBox(width: 8),
        Text(
          '${room.giaTien}\$ per. night',
          style: TextStyle(
            fontWeight: .bold,
            fontSize: textSize,
            color: textColor,
          ),
        ),
      ],
    );
  }
}
