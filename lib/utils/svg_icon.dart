import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

Padding stateSvgIcon({
  String? assetName,
  bool? active = true,
  Color? activeColor = Colors.red,
}) {
  return Padding(
    padding: const EdgeInsets.all(4),
    child: SvgPicture.asset(
      assetName!,
      width: 24,
      height: 24,
      colorFilter: ColorFilter.mode(
        (active == true) ? activeColor as Color : Colors.grey,
        BlendMode.srcIn,
      ),
    ),
  );
}

Padding normalSvgIcon({
  String? assetName,
  Color color = Colors.black,
  double size = 24,
  double padding = 4,
}) {
  return Padding(
    padding: EdgeInsets.all(padding),
    child: SvgPicture.asset(
      assetName!,
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    ),
  );
}
