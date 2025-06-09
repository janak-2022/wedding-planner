import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class ThemeIconWidget extends StatefulWidget {
  const ThemeIconWidget({super.key, required this.icon, this.size = 26});

  final String icon;
  final double size;

  @override
  State<ThemeIconWidget> createState() => _ThemeIconWidgetState();
}

class _ThemeIconWidgetState extends State<ThemeIconWidget> {
  late Future<String> _svgFuture;
  String? _lastIconPath;

  @override
  void didUpdateWidget(covariant ThemeIconWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.icon != _lastIconPath) {
      _loadSvg();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadSvg();
  }

  void _loadSvg() {
    _lastIconPath = widget.icon;
    _svgFuture = _loadAndRecolorSvg(widget.icon);
  }

  Future<String> _loadAndRecolorSvg(String assetPath) async {
    String rawSvg = await DefaultAssetBundle.of(context).loadString(assetPath);
    final color = Theme.of(context).primaryColor;
    return rawSvg.replaceAll("#7DA89B", color.toHex());
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: _svgFuture,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return SizedBox(
            height: widget.size,
            width: widget.size,
            child: LoadingWidget(size: ProgressSize.medium),
          );
        }
        return SvgPicture.string(
          snapshot.data!,
          height: widget.size,
          width: widget.size,
        );
      },
    );
  }
}
