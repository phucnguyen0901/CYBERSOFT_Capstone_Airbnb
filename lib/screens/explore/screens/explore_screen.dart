import 'package:airbnb_cybersoft/models/room_model.dart';
import 'package:airbnb_cybersoft/screens/explore/screens/search_screen.dart';
import 'package:airbnb_cybersoft/screens/explore/widgets/map_button.dart';
import 'package:airbnb_cybersoft/services/room_service.dart';
import 'package:airbnb_cybersoft/utils/constant.dart';
import 'package:airbnb_cybersoft/screens/explore/widgets/room_tile.dart';
import 'package:airbnb_cybersoft/screens/shared_widget/svg_icon.dart';
import 'package:flutter/material.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  List<PhongViewModel> rooms = [];

  @override
  void initState() {
    RoomService.getRooms()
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
    return DefaultTabController(
      length: tabBarItems.length,
      child: Scaffold(
        appBar: _appBar(),
        floatingActionButton: MapButton(),
        body: SafeArea(
          left: false,
          child: (currentWidth < 650) ? _compactView() : _largeView(),
        ),
      ),
    );
  }

  GridView _largeView() {
    return GridView.builder(
      padding: EdgeInsets.all(16),
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 400,
        mainAxisSpacing: 16,
        crossAxisSpacing: 24,
        childAspectRatio: 0.68,
      ),
      itemCount: rooms.length,
      itemBuilder: (context, index) {
        var room = rooms[index];
        return RoomTile(room: room, spacing: 0);
      },
    );
  }

  ListView _compactView() {
    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.all(16),
      itemCount: rooms.length,
      itemBuilder: (context, index) {
        var room = rooms[index];
        return RoomTile(room: room);
      },
    );
  }

  AppBar _appBar() {
    return AppBar(
      toolbarHeight: 80,
      centerTitle: true,
      title: GestureDetector(
        onTap: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => const SearchScreen()));
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(100),
          ),
          child: Row(
            children: [
              const Icon(Icons.search_rounded),
              const SizedBox(width: 16),
              const Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    'Where to?',
                    style: TextStyle(fontSize: 16, fontWeight: .bold),
                  ),
                  Text(
                    'Anywhere - Any week - Add guest',
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
              Expanded(child: const SizedBox()),
              const Icon(Icons.filter_list),
            ],
          ),
        ),
      ),
      bottom: TabBar(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        labelPadding: const EdgeInsets.symmetric(horizontal: 24),
        indicatorSize: TabBarIndicatorSize.label,
        indicatorColor: Colors.black,
        labelColor: Colors.black,
        tabs: List.generate(tabBarItems.length, (index) {
          final tabBarItem = tabBarItems[index];
          return Tab(
            icon: normalSvgIcon(assetName: tabBarItem['icon']),
            text: tabBarItem['label'],
          );
        }),
      ),
    );
  }
}
