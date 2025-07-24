import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class ReferralProgramScreen extends StatelessWidget {
  const ReferralProgramScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScaffoldWidget(
      backgroundColor: AppColors.greenPrimary,
      appBar: AppBarWidget(title: context.strings.referralProgram),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            _HeaderSection(),
            const SizedBox(height: 50),
            _ReferralCodeSection(),
          ],
        ),
      ),
    );
  }
}

class _HeaderSection extends StatelessWidget {
  const _HeaderSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.strings.earnSubscriptionPlanByReferring,
          style: context.textStyles.textStyle32.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          context.strings.shareWithFriendsMessage,
          style: context.textStyles.textStyle16.copyWith(
            color: Colors.white.withValues(alpha: 0.9),
            height: 1.4,
          ),
        ),
      ],
    );
  }
}

class _ReferralCodeSection extends StatelessWidget {
  const _ReferralCodeSection();

  @override
  Widget build(BuildContext context) {
    const referralCode = 'WEED1234';

    return Row(
      children: [
        Expanded(
          child: _ReferralCodeCard(code: referralCode),
        ),
        const SizedBox(width: 12),
        _ShareButton(),
      ],
    );
  }
}

class _ReferralCodeCard extends StatelessWidget {
  final String code;

  const _ReferralCodeCard({required this.code});

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      background: Colors.white.withValues(alpha: 0.1),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      borderRadius: BorderRadius.circular(12),
      child: Row(
        children: [
          Expanded(
            child: Text(
              code,
              style: context.textStyles.textStyle16.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.2,
              ),
            ),
          ),
          _CopyButton(code: code),
        ],
      ),
    );
  }
}

class _CopyButton extends StatelessWidget {
  final String code;

  const _CopyButton({required this.code});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        context.strings.comingSoon.showToast();
      },
      child: Text(
        context.strings.copy,
        style: context.textStyles.textStyle14.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
      style: TextButton.styleFrom(
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}

class _ShareButton extends StatelessWidget {
  const _ShareButton();

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () async {
        context.strings.comingSoon.showToast();
        /*final result = await ShareHelper().shareInvitation(
          context,
          'WEED1234',
          'WEED1234',
        );
        if (result.status == ShareResultStatus.success) {
          "WEED1234".showToast();
        }*/
      },
      child: Text(
        context.strings.share,
        style: context.textStyles.textStyle14.copyWith(
          color: AppColors.greenPrimary,
          fontWeight: FontWeight.w600,
        ),
      ),
      style: TextButton.styleFrom(
        backgroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }
}
