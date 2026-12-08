import 'package:airbnb_cybersoft/models/room_model.dart';
import 'package:flutter/material.dart';

class RoomName extends StatelessWidget {
  const RoomName({super.key, required this.room, this.textSize = 16});

  final PhongViewModel room;
  final double textSize;

  @override
  Widget build(BuildContext context) {
    return Text(
      room.tenPhong,
      style: TextStyle(fontWeight: .bold, fontSize: textSize),
      maxLines: 2,
      overflow: .ellipsis,
    );
  }
}
