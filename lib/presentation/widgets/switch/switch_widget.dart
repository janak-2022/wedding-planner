import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class SwitchWidget extends StatelessWidget {
  const SwitchWidget({
    super.key,
    required this.value,
    required this.onChanged,
    this.enabled = true,
  });

  final bool value;
  final bool enabled;
  final void Function(bool value) onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? () => onChanged(!value) : null,
      behavior: HitTestBehavior.opaque,
      child: _SwitchIconWidget(icon: value ? AppIcons.icSwitchOn : AppIcons.icSwitchOff),
    );
  }
}

class _SwitchIconWidget extends StatefulWidget {
  const _SwitchIconWidget({required this.icon});

  final String icon;

  @override
  State<_SwitchIconWidget> createState() => _SwitchIconWidgetState();
}

class _SwitchIconWidgetState extends State<_SwitchIconWidget> {
  late Future<String> _svgFuture;
  late String _currentIcon;
  late Color _currentColor;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _currentColor = Theme.of(context).primaryColor;
    _currentIcon = widget.icon;
    _svgFuture = _loadAndRecolorSvg(_currentIcon, _currentColor);
  }

  @override
  void didUpdateWidget(covariant _SwitchIconWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    final newColor = Theme.of(context).primaryColor;
    final iconChanged = widget.icon != _currentIcon;
    final colorChanged = newColor != _currentColor;

    if (iconChanged || colorChanged) {
      _currentIcon = widget.icon;
      _currentColor = newColor;
      _svgFuture = _loadAndRecolorSvg(_currentIcon, _currentColor);
    }
  }

  Future<String> _loadAndRecolorSvg(String assetPath, Color color) async {
    final rawSvg = await DefaultAssetBundle.of(context).loadString(assetPath);
    return rawSvg.replaceAll('#7DA89B', color.toHex());
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: _svgFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SizedBox(
            height: 26,
            width: 46,
            child: Center(child: LoadingWidget(size: ProgressSize.medium)),
          );
        }

        return SvgPicture.string(
          snapshot.data!,
          height: 26,
          width: 46,
        );
      },
    );
  }
}
