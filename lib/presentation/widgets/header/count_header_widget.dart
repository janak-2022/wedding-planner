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
    this.suffix = '',
    this.onEditTap,
  });

  final String title;
  final String suffix;
  final List<CountData> items;
  final VoidCallback? onEditTap;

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
    return Stack(
      children: [
        ContainerWidget(
          child: Column(
            children: [
              Text(
                '${title}: ${total}$suffix',
                style: context.textStyles.textStyle16.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              PrimerProgressBar(
                showLegend: false,
                maxTotalValue: total > 0 ? total : 1,
                barStyle: SegmentedBarStyle(
                  gap: 0.1,
                  padding: EdgeInsets.zero,
                  backgroundColor: Theme.of(
                    context,
                  ).primaryColor.getColorShade(10),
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

/*

class _AddBudgetWidget extends StatelessWidget {
  const _AddBudgetWidget();

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10),
          Text(
            context.strings.addTotalBudget,
            style: context.textStyles.textStyle22.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 10),
          _BudgetTitleWidget(),
          SizedBox(height: 10),
          _BudgetAmountWidget(),
          SizedBox(height: 20),
          ButtonWidget(
            text: context.strings.save,
            onPressed: () {},
            autoResize: false,
          ),
        ],
      ),
    );
  }
}

class _BudgetTitleWidget extends StatelessWidget {
  const _BudgetTitleWidget();

  @override
  Widget build(BuildContext context) {
    return InputTextWidget(
      controller: TextEditingController(),
      hintText: context.strings.title,
      prefixIcon: SvgPicture.asset(AppIcons.icTaskTitle),
      textInputAction: TextInputAction.next,
      validator: (value) {
        return context.validator.validateEmptyField(
          value,
          context.strings.erTitleEmpty,
        );
      },
    );
  }
}

class _BudgetAmountWidget extends StatelessWidget {
  const _BudgetAmountWidget();

  @override
  Widget build(BuildContext context) {
    return InputTextWidget(
      controller: TextEditingController(),
      hintText: context.strings.amount,
      prefixIcon: SvgPicture.asset(AppIcons.icCurrencyEuro),
      textInputAction: TextInputAction.next,
      validator: (value) {
        return context.validator.validateEmptyField(
          value,
          context.strings.erTitleEmpty,
        );
      },
    );
  }
}
*/
