import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:primer_progress_bar/primer_progress_bar.dart';

class CountData {
  CountData({required this.count, required this.name});

  final int count;
  final String name;
}

class CountHeaderWidget extends StatelessWidget {
  const CountHeaderWidget({
    super.key,
    required this.title,
    required this.items,
    this.total,
    this.suffix = '',
    this.onEditTap,
  });

  final String title;
  final String? total;
  final String suffix;
  final List<CountData> items;
  final VoidCallback? onEditTap;

  List<Segment> _getSegments(BuildContext context) {
    return List.generate(items.length, (index) {
      final color = Theme.of(context).primaryColor;
      return Segment(
      /*  value: 1,*/
        value: items[index].count,
        color: color.getColorShade(index + 1, totalShades: items.length),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final total = items.fold(0, (total, e) => total + e.count);

    final color = Theme.of(context).primaryColor;

    return Stack(
      children: [
        ContainerWidget(
          child: Column(
            children: [
              Text(
                '${title}: ${this.total ?? '$total$suffix'}',
                style: context.textStyles.textStyle16.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              PrimerProgressBar(
                showLegend: false,
                maxTotalValue: items.length > 0 ? items.length : 1,
                barStyle: SegmentedBarStyle(
                  gap: 0.1,
                  padding: EdgeInsets.zero,
                  backgroundColor: color.getColorShade(10),
                ),
                segments: _getSegments(context),
              ),
              const SizedBox(height: 10),
              _StatusCountWidget(items: items, suffix: suffix),
            ],
          ),
        ),
        onEditTap != null
            ? Positioned(
                top: 2,
                right: 4,
                child: IconButton(
                  onPressed: onEditTap,
                  icon: SvgPicture.asset(
                    AppIcons.icEditDropdown,
                    width: 16,
                    height: 16,
                  ),
                  style: IconButton.styleFrom(
                    iconSize: 26,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                  ),
                ),
              )
            : SizedBox.shrink(),
      ],
    );
  }
}

class _StatusCountWidget extends StatelessWidget {
  const _StatusCountWidget({required this.items, this.suffix = ''});

  final String suffix;
  final List<CountData> items;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      mainAxisSize: items.length > 1 ? MainAxisSize.max : MainAxisSize.min,
      children: List.generate(items.length, (index) {
        return _StatusTextWidget(
          text: '${items[index].name} ${items[index].count}$suffix',
        );
      }),
    );
  }
}

class _StatusTextWidget extends StatelessWidget {
  final String text;

  const _StatusTextWidget({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: context.textStyles.textStyle10.copyWith(
        color: AppColors.cTextLight,
      ),
    );
  }
}
