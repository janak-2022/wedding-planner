import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class SplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<AuthCubit>().init();
    });

    return ScaffoldWidget(
      safeArea: false,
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
    final size = Platform.isAndroid ? 192.0 : 170.0;

    final height = (MediaQuery.sizeOf(context).height + size) / 2;

    return Stack(
      alignment: Alignment.center,
      children: [
        Center(
          child: Image.asset(AppIcons.icAppLogo, width: size, height: size),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: height + 10),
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
      ],
    );
  }
}
