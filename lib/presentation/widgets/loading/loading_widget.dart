import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

enum ProgressSize { small, medium, large }

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({
    super.key,
    this.size = ProgressSize.large,
    this.foregroundColor = AppColors.bluePrimary,
  });

  final ProgressSize size;
  final Color foregroundColor;

  double _getSize(ProgressSize size) {
    return size == ProgressSize.large
        ? 40
        : size == ProgressSize.medium
        ? 25
        : 15;
  }

  double _getStrokeWidth(ProgressSize size) {
    return size == ProgressSize.large
        ? 3
        : size == ProgressSize.medium
        ? 1
        : 0.5;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: _getSize(size),
      height: _getSize(size),
      child: Center(
        child: CircularProgressIndicator(
          strokeWidth: _getStrokeWidth(size),
          strokeCap: StrokeCap.round,
          color: foregroundColor,
        ),
      ),
    );
  }
}

class _ProgressTemplate extends StatelessWidget {
  const _ProgressTemplate();

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        LoadingWidget(size: ProgressSize.large),
        LoadingWidget(size: ProgressSize.medium),
        LoadingWidget(size: ProgressSize.small),
      ],
    );
  }
}
