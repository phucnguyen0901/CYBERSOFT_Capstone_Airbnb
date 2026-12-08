import 'package:airbnb_cybersoft/utils/constant.dart';
import 'package:airbnb_cybersoft/screens/shared_widget/svg_icon.dart';
import 'package:flutter/material.dart';

class DateView extends StatelessWidget {
  const DateView({super.key, required this.range, required this.dayCount});

  final DateTimeRange<DateTime>? range;
  final int dayCount;

  @override
  Widget build(BuildContext context) {
    final Widget calendarIcon = normalSvgIcon(
      assetName: 'assets/icons/detail_room_icon/Calendar-2.svg',
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 40),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Row(
                children: [
                  calendarIcon,
                  const SizedBox(width: 8),
                  Text(
                    (range == null)
                        ? 'Start date'
                        : '${range!.start.day}-${range!.start.month}-${range!.start.year}',
                  ),
                ],
              ),
              const SizedBox(width: 16),
              const Icon(Icons.arrow_right_alt_rounded),
              const SizedBox(width: 16),
              Row(
                children: [
                  calendarIcon,
                  const SizedBox(width: 8),
                  Text(
                    (range == null)
                        ? 'End date'
                        : '${range!.end.day}-${range!.end.month}-${range!.end.year}',
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 32, child: Divider()),
          Text(
            (range == null)
                ? 'No booking infomation'
                : 'Booking for: $dayCount day(s)',
            style: const TextStyle(color: primaryColor, fontWeight: .bold),
          ),
        ],
      ),
    );
  }
}
