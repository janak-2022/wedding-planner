import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

Future<bool?> showBuyPremiumAlert(BuildContext context) async {
  return await showDialog<bool>(
    context: context,
    barrierDismissible: true,
    builder: (context) => Dialog(
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.symmetric(horizontal: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: SvgPicture.asset(
                    AppIcons.icBuyPremium,
                    width: 100,
                    height: 100,
                  ),
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: IconButton(
                    icon: Icon(
                      Icons.close_rounded,
                      color: AppColors.cTextLight,
                    ),
                    style: IconButton.styleFrom(
                      iconSize: 26,
                      padding: EdgeInsets.symmetric(vertical: 6, horizontal: 6),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () => context.pop(),
                  ),
                ),
              ],
            ),
            Text(
              context.strings.upgradeToPremium,
              style: context.textStyles.textStyle22.copyWith(
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                context.strings.upgradeToPremiumMessage,
                style: context.textStyles.textStyle16.copyWith(
                  color: AppColors.cTextLight,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 20),
            ListView.separated(
              itemCount: context.strings.premiumFeatures.length,
              shrinkWrap: true,
              padding: EdgeInsets.symmetric(horizontal: 20),
              physics: NeverScrollableScrollPhysics(),
              separatorBuilder: (_, _) => SizedBox(height: 10),
              itemBuilder: (context, index) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.check_rounded,
                      color: Theme.of(context).primaryColor,
                      size: 20,
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        context.strings.premiumFeatures[index],
                        style: context.textStyles.textStyle12.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.cTextLight,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ButtonWidget.elevated(
                text: context.strings.update,
                onPressed: () => context.pop(true),
              ),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    ),
  );
}

class _CheckItemWidget extends StatelessWidget {
  const _CheckItemWidget({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: null,
      icon: Icon(
        Icons.check_rounded,
        color: Colors.green,
      ),
      label: Text(title),
      style: TextButton.styleFrom(
        alignment: Alignment.centerLeft,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        textStyle: context.textStyles.textStyle12.copyWith(
          color: AppColors.cTextLight,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
