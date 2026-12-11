import 'package:airbnb_cybersoft/models/room_model.dart';
import 'package:airbnb_cybersoft/screens/room_detail/detail_screen.dart';
import 'package:airbnb_cybersoft/screens/shared_widget/room_image.dart';
import 'package:airbnb_cybersoft/screens/shared_widget/room_location.dart';
import 'package:airbnb_cybersoft/screens/shared_widget/room_name.dart';
import 'package:airbnb_cybersoft/screens/shared_widget/room_price.dart';
import 'package:flutter/material.dart';

class RoomTile extends StatelessWidget {
  const RoomTile({super.key, required this.room, this.spacing = 48});
  final PhongViewModel room;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    var room2 = room;
    return GestureDetector(
      onTap: () => Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (context) => DetailScreen(room: room))),
      child: SizedBox(
        child: Column(
          mainAxisSize: .min,
          crossAxisAlignment: .start,
          children: [
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(24),
              child: RoomImage(room: room2),
            ),
            const SizedBox(height: 16),
            RoomName(room: room),
            const SizedBox(height: 8),
            RoomLocation(room: room, color: Colors.grey),
            const SizedBox(height: 4),
            RoomPrice(room: room),
            SizedBox(height: spacing),
          ],
        ),
      ),
    );
  }
}
