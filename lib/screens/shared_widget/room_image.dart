import 'package:airbnb_cybersoft/models/room_model.dart';
import 'package:flutter/material.dart';

class RoomImage extends StatelessWidget {
  const RoomImage({super.key, required this.room});

  final PhongViewModel room;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: Image.network(
        room.hinhAnh,
        fit: .cover,
        errorBuilder: (context, error, stackTrace) => Container(
          color: Colors.grey[300],
          child: const Center(child: Icon(Icons.image_not_supported)),
        ),
      ),
    );
  }
}
