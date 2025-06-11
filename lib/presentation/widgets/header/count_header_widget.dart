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
    this.isEdit,
  });

  final String title;
  final List<CountData> items;
  final bool? isEdit;

  List<Segment> _getSegments(BuildContext context) {
    return List.generate(items.length, (index) {
      final color = Theme.of(context).primaryColor;
      return Segment(
        value: items[index].count,
        color: color.getColorShade(index + 1, totalShades: items.length),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final total = items.fold(0, (total, e) => total + e.count);
    return ContainerWidget(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  '${title}: ${total}',
                  style: context.textStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              if (isEdit == true)
                IconButton(
                  onPressed: () {},
                  icon: SvgPicture.asset(AppIcons.icEditDropdown),
                ),
            ],
          ),
          const SizedBox(height: 10),
          PrimerProgressBar(
            showLegend: false,
            maxTotalValue: total > 0 ? total : 1,
            barStyle: SegmentedBarStyle(
              gap: 0.1,
              padding: EdgeInsets.zero,
              backgroundColor: Theme.of(context).primaryColor.getColorShade(10),
            ),
            segments: _getSegments(context),
          ),
          const SizedBox(height: 10),
          _StatusCountWidget(items: items),
        ],
      ),
    );
  }
}

class _StatusCountWidget extends StatelessWidget {
  const _StatusCountWidget({required this.items});

  final List<CountData> items;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      mainAxisSize: items.length > 1 ? MainAxisSize.max : MainAxisSize.min,
      children: List.generate(items.length, (index) {
        return _StatusTextWidget(
          text: '${items[index].name} ${items[index].count}',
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
