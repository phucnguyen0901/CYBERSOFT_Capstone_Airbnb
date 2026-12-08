import 'package:airbnb_cybersoft/providers/activity_provider.dart';
import 'package:airbnb_cybersoft/providers/user_provider.dart';
import 'package:airbnb_cybersoft/screens/profile/widgets/activity_tile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ActivityListView extends StatefulWidget {
  const ActivityListView({super.key});

  @override
  State<ActivityListView> createState() => _ActivityListViewState();
}

class _ActivityListViewState extends State<ActivityListView> {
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
        : ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            reverse: true,
            itemCount: activities.length,
            padding: const EdgeInsets.all(16),
            itemBuilder: (context, index) {
              final reserveInfo = activities[index];
              final room = rooms[index];
              return ActivityTile(room: room, reserveInfo: reserveInfo);
            },
          );
  }
}
