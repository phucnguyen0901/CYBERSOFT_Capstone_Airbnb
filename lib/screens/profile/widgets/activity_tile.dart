import 'package:airbnb_cybersoft/models/booking_model.dart';
import 'package:airbnb_cybersoft/models/room_model.dart';
import 'package:airbnb_cybersoft/screens/room_detail/detail_screen.dart';
import 'package:airbnb_cybersoft/screens/shared_widget/room_image.dart';
import 'package:airbnb_cybersoft/screens/shared_widget/svg_icon.dart';
import 'package:flutter/material.dart';

class ActivityTile extends StatelessWidget {
  const ActivityTile({
    super.key,
    required this.room,
    required this.reserveInfo,
  });

  final PhongViewModel room;
  final DatPhongViewModel reserveInfo;

  String dateTime(String dtString) {
    int y = DateTime.parse(dtString).year;
    int m = DateTime.parse(dtString).month;
    int d = DateTime.parse(dtString).day;
    return '$d-$m-$y';
  }

  @override
  Widget build(BuildContext context) {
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
              child: RoomImage(room: room),
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: .start,
              children: [
                Expanded(
                  child: Text(
                    room.tenPhong,
                    style: const TextStyle(fontWeight: .bold),
                    maxLines: 2,
                    overflow: .ellipsis,
                  ),
                ),
                const SizedBox(width: 32),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                normalSvgIcon(
                  assetName: 'assets/icons/detail_room_icon/Calendar-2.svg',
                  size: 20,
                  padding: 0,
                  color: Colors.grey,
                ),
                const SizedBox(width: 8),
                Row(
                  children: [
                    Text(
                      dateTime(reserveInfo.ngayDen),
                      style: const TextStyle(color: Colors.grey),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Icon(
                        Icons.arrow_right_alt_rounded,
                        color: Colors.grey,
                      ),
                    ),
                    Text(
                      dateTime(reserveInfo.ngayDi),
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.people_outlined, color: Colors.grey, size: 20),
                const SizedBox(width: 8),
                Text(
                  '${reserveInfo.soLuongKhach.toString()} guest(s)',
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }
}
