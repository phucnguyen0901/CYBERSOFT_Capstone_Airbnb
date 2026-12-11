import 'package:airbnb_cybersoft/models/room_model.dart';
import 'package:airbnb_cybersoft/screens/explore/widgets/room_tile.dart';
import 'package:airbnb_cybersoft/services/room_service.dart';
import 'package:flutter/material.dart';

class ExploreAtLocation extends StatefulWidget {
  const ExploreAtLocation({
    super.key,
    required this.maViTri,
    required this.diaChi,
  });
  final int maViTri;
  final String diaChi;

  @override
  State<ExploreAtLocation> createState() => _ExploreAtLocation();
}

class _ExploreAtLocation extends State<ExploreAtLocation> {
  List<PhongViewModel> rooms = [];

  @override
  void initState() {
    RoomService.getRoomByLocation(widget.maViTri)
        .then((value) {
          setState(() {
            rooms = value;
          });
        })
        .catchError((err) {
          throw Exception(err);
        });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var currentWidth = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: _appBar(),
      body: (currentWidth < 650) ? _compactView() : _largeView(),
      // body: _compactView(),
    );
  }

  SafeArea _largeView() {
    return SafeArea(
      child: GridView.builder(
        padding: EdgeInsets.all(16),
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 400,
          childAspectRatio: 0.68,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
        ),
        itemCount: rooms.length,
        itemBuilder: (context, index) {
          var room = rooms[index];
          return RoomTile(room: room, spacing: 0);
        },
      ),
    );
  }

  SafeArea _compactView() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: ListView.builder(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(16),
          itemCount: rooms.length,
          itemBuilder: (context, index) {
            var room = rooms[index];
            return RoomTile(room: room);
          },
        ),
      ),
    );
  }

  AppBar _appBar() {
    return AppBar(
      automaticallyImplyLeading: false,
      centerTitle: true,
      toolbarHeight: 80,
      title: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(100),
        ),
        child: Row(
          children: [
            const Icon(Icons.search_rounded),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: .start,
              children: [
                const Text('Location: ', style: TextStyle(fontSize: 12)),
                const SizedBox(height: 4),
                Text(
                  widget.diaChi,
                  style: const TextStyle(fontSize: 16, fontWeight: .bold),
                  maxLines: 1,
                  overflow: .ellipsis,
                ),
              ],
            ),
            Expanded(child: const SizedBox()),
            IconButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              icon: const Icon(Icons.close_rounded),
            ),
          ],
        ),
      ),
    );
  }
}
