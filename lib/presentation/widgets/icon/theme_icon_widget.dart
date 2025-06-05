import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class ThemeIconWidget extends StatelessWidget {
  const ThemeIconWidget({super.key, required this.icon, this.size = 26});

  final String icon;
  final double size;

  Future<Widget> recolorSvg(BuildContext context, String assetPath) async {
    String rawSvg = await rootBundle.loadString(assetPath);

    final color = Theme.of(context).primaryColor;

    rawSvg = rawSvg.replaceAll("#7DA89B", color.toHex());

    return SvgPicture.string(
      rawSvg,
      height: size,
      width: size,
    ); // Use size parameter
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Widget>(
      future: recolorSvg(context, icon),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return SizedBox(
            height: size,
            width: size,
            child: LoadingWidget(size: ProgressSize.medium),
          );
        } else if (snapshot.hasError) {
          return const Icon(Icons.error, size: 24);
        } else {
          return snapshot.data!;
        }
      },
    );
  }
}
