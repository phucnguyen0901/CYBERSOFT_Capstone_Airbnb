import 'package:airbnb_cybersoft/models/room_model.dart';
import 'package:airbnb_cybersoft/screens/room_detail/widgets/bottom_bar.dart';
import 'package:airbnb_cybersoft/screens/room_detail/widgets/review_area.dart';
import 'package:airbnb_cybersoft/screens/room_detail/widgets/bedroom_area.dart';
import 'package:airbnb_cybersoft/screens/room_detail/widgets/conveniences_area.dart';
import 'package:airbnb_cybersoft/screens/shared_widget/room_location.dart';
import 'package:airbnb_cybersoft/screens/shared_widget/room_image.dart';
import 'package:airbnb_cybersoft/screens/shared_widget/divider_widget.dart';
import 'package:airbnb_cybersoft/screens/shared_widget/room_name.dart';
import 'package:airbnb_cybersoft/utils/constant.dart';
import 'package:airbnb_cybersoft/screens/shared_widget/svg_icon.dart';
import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.room});
  final PhongViewModel room;

  @override
  Widget build(BuildContext context) {
    var currentWidth = MediaQuery.sizeOf(context).width;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: _appBar(context),
      body: (currentWidth < 650) ? _compactView() : _largeView(),
      bottomSheet: BottomBar(room: room),
    );
  }

  AppBar _appBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      leading: IconButton(
        onPressed: () => Navigator.of(context).pop(),
        icon: Icon(Icons.arrow_back),
        style: IconButton.styleFrom(backgroundColor: Colors.white),
      ),
    );
  }

  Widget _largeView() {
    return Row(
      crossAxisAlignment: .start,
      children: [
        Expanded(
          flex: 3,
          child: SingleChildScrollView(
            child: Column(
              children: [
                RoomImage(room: room),
                const SizedBox(height: 16),
                SafeArea(
                  top: false,
                  right: false,
                  child: Padding(
                    padding: EdgeInsets.only(left: 16),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        RoomName(room: room),
                        const SizedBox(height: 16),
                        RoomLocation(room: room),
                        const DividerWidget(),
                        Text(room.moTa),
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          flex: 4,
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: SafeArea(
              top: false,
              left: false,
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  const SizedBox(height: 16),
                  BedroomArea(room: room),
                  const DividerWidget(),
                  ConveniencesArea(room: room),
                  const DividerWidget(),
                  ReviewArea(maPhong: room.id!),
                  const DividerWidget(),
                  _notice(),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  SingleChildScrollView _compactView() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          RoomImage(room: room),
          const SizedBox(height: 16),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  RoomName(room: room, textSize: titleFontSize),
                  const SizedBox(height: 16),
                  RoomLocation(room: room),
                  const DividerWidget(),
                  Text(room.moTa),
                  const DividerWidget(),
                  BedroomArea(room: room),
                  const DividerWidget(),
                  ConveniencesArea(room: room),
                  const DividerWidget(),
                  ReviewArea(maPhong: room.id!),
                  const DividerWidget(),
                  _notice(),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Row _notice() {
    return Row(
      children: [
        Expanded(
          child: const Text(
            'To protect your payment, never transfer money or communicate outside of the Airbnb Cybersoft website or app.',
            style: TextStyle(fontSize: 14),
          ),
        ),
        const SizedBox(width: 24),
        normalSvgIcon(
          assetName: 'assets/icons/detail_room_icon/Airbnb-Protect.svg',
          color: primaryColor,
        ),
      ],
    );
  }
}
