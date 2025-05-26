import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class SplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWidget(
      backgroundColor: AppColors.greenPrimary,
      body: _SplashScreenContent(),
    );
  }
}

class _SplashScreenContent extends StatefulWidget {
  @override
  State<_SplashScreenContent> createState() => _SplashScreenContentState();
}

class _SplashScreenContentState extends State<_SplashScreenContent> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWidget(
      backgroundColor: Theme.of(context).primaryColor,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(AppIcons.icAppLogo, width: 170, height: 170),
            const SizedBox(height: 10),
            Text(
              context.strings.appName,
              style: context.textStyles.textStyle18.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: 200,
              child: Text(
                context.strings.splashSubtitle,
                style: context.textStyles.textStyle12.copyWith(
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
