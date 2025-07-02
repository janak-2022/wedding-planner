import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class EventActivityCardWidget extends StatefulWidget {
  const EventActivityCardWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.date,
    required this.description,
    this.hasReadMore = false,
    this.isExpanded = false,
  });

  final IconData icon;
  final String title;
  final String date;
  final String description;
  final bool hasReadMore;
  final bool isExpanded;

  @override
  State<EventActivityCardWidget> createState() =>
      _EventActivityCardWidgetState();
}

class _EventActivityCardWidgetState extends State<EventActivityCardWidget> {
  late bool _isExpanded;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.isExpanded;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.title,
                    style: context.textStyles.textStyle16.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down,
                  color: AppColors.cInputIcon,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(AppIcons.icCalenderFilled),
                  const SizedBox(width: 8),
                  Text(
                    widget.date,
                    style: context.textStyles.textStyle12.copyWith(
                      color: AppColors.cTextLight,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: _isExpanded || !widget.hasReadMore
                        ? widget.description
                        : '${widget.description.substring(0, widget.description.length > 100 ? 100 : widget.description.length)}...',
                    style: context.textStyles.textStyle14.copyWith(
                      color: AppColors.cTextLight,
                      height: 1.4,
                    ),
                  ),
                  if (widget.hasReadMore)
                    TextSpan(
                      text: _isExpanded ? 'Read Less' : 'Read More',
                      style: context.textStyles.textStyle14.copyWith(
                        color: Theme.of(context).primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          setState(() {
                            _isExpanded = !_isExpanded;
                          });
                        },
                    ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
