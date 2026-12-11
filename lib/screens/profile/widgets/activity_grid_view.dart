import 'package:airbnb_cybersoft/providers/activity_provider.dart';
import 'package:airbnb_cybersoft/providers/user_provider.dart';
import 'package:airbnb_cybersoft/screens/profile/widgets/activity_tile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ActivityGridView extends StatefulWidget {
  const ActivityGridView({super.key});

  @override
  State<ActivityGridView> createState() => _ActivityGridView();
}

class _ActivityGridView extends State<ActivityGridView> {
  @override
  void initState() {
    super.initState();
    final userProvider = context.read<UserProvider>();
    final maNguoiDung = userProvider.user.id!;
    final activityProvider = context.read<ActivityProvider>();
    activityProvider.getActivities(maNguoiDung);
  }

  @override
  Widget build(BuildContext context) {
    final activities = context.watch<ActivityProvider>().activities;
    final rooms = context.watch<ActivityProvider>().rooms;
    return (rooms.isEmpty)
        ? Padding(
            padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 16),
            child: Center(
              child: const Text(
                'No activities yet!',
                style: TextStyle(color: Colors.grey),
              ),
            ),
          )
        : Directionality(
            textDirection: TextDirection.rtl,
            child: GridView.builder(
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 400,
                childAspectRatio: 0.68,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
              ),
              shrinkWrap: true,
              reverse: true,
              padding: const EdgeInsets.all(16),
              itemCount: activities.length,
              itemBuilder: (context, index) {
                final reserveInfo = activities[index];
                final room = rooms[index];
                return Directionality(
                  textDirection: TextDirection.ltr,
                  child: ActivityTile(
                    room: room,
                    reserveInfo: reserveInfo,
                    spacing: 0,
                  ),
                );
              },
            ),
          );
  }
}
