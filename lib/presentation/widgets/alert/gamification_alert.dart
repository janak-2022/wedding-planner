import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

Future<void> showGamificationAlert({required Gamification data}) async {
  final context = Routes().rootNavigatorKey.currentState?.overlay?.context;
  if (context == null) return;

  await showDialog<void>(
    context: context,
    barrierDismissible: true,
    useRootNavigator: false,
    builder: (context) => Dialog(
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.symmetric(horizontal: 30),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: _GamificationContentWidget(data: data),
    ),
  );
}

class _GamificationContentWidget extends StatelessWidget {
  const _GamificationContentWidget({required this.data});

  final Gamification data;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              icon: Icon(
                Icons.close_rounded,
                color: AppColors.cTextLight,
              ),
              style: IconButton.styleFrom(
                iconSize: 20,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(color: Colors.black12, width: 0.5),
                ),
                padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              onPressed: () => context.pop(),
            ),
          ),
          Text(
            context.strings.gamificationHeader,
            style: context.textStyles.textStyle16.copyWith(
              fontWeight: FontWeight.w600,
              color: Color(0xFF637CB4),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 26),
          Stack(
            alignment: Alignment.center,
            children: [
              Positioned.fill(
                child: SvgPicture.asset(
                  AppIcons.icGamificationBg,
                  fit: BoxFit.fill,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 0),
                child: _GamificationIconWidget(icon: data.icon),
              ),
              /*Positioned.fill(
                child: Image.asset(
                  Confetti.icGamificationConfetti,
                  fit: BoxFit.fill,
                ),
              ),*/
            ],
          ),
          SizedBox(height: 26),
          Text(
            data.title,
            style: context.textStyles.textStyle18.copyWith(
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 6),
          Text(
            data.description,
            style: context.textStyles.textStyle14.copyWith(
              color: AppColors.cTextLight,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 26),
          Padding(
            padding: const EdgeInsets.all(6),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),
              clipBehavior: Clip.hardEdge,
              child: ButtonWidget.elevated(
                text: context.strings.gamificationButton,
                onPressed: () => context.pop(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GamificationIconWidget extends StatelessWidget {
  const _GamificationIconWidget({required this.icon});

  final String icon;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(90),
      child: Image.network(
        icon,
        width: 180,
        height: 180,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              color: Color(0xFFE2ECE6),
              borderRadius: BorderRadius.circular(90),
            ),
            alignment: Alignment.center,
            child: LoadingWidget(),
          );
        },
        errorBuilder: (_, _, _) => Container(
          width: 180,
          height: 180,
          decoration: BoxDecoration(
            color: Color(0xFFEFE6E3),
            borderRadius: BorderRadius.circular(90),
          ),
          alignment: Alignment.center,
          child: Icon(
            Icons.broken_image,
            color: Colors.white,
            size: 90,
          ),
        ),
      ),
    );
  }
}
