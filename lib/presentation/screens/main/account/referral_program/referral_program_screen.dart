import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:share_plus/share_plus.dart';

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
            ProfileBuilderWidget(
              builder: (context, data) {
                return _ReferralCodeSection(
                  name: data.name,
                  code: /*data.referralCode*/ 'WEED1234',
                );
              },
            ),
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
  const _ReferralCodeSection({required this.name, required this.code});

  final String name;
  final String code;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _ReferralCodeCard(code: code)),
        const SizedBox(width: 16),
        _ShareButton(name: name, code: code),
      ],
    );
  }
}

class _ReferralCodeCard extends StatelessWidget {
  const _ReferralCodeCard({required this.code});
  final String code;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: TextEditingController(text: code),
      style: context.textStyles.textStyle16.copyWith(
        fontWeight: FontWeight.w500,
        color: Colors.white,
      ),
      readOnly: true,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.1),
        suffix: TextButton(
          onPressed: () => ShareHelper.instance.copyText(
            code,
            context.strings.referralCodeCopied,
          ),
          child: Text(
            context.strings.copy,
            style: context.textStyles.textStyle14.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          style: TextButton.styleFrom(
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          ),
        ),
      ),
    );
  }
}

class _ShareButton extends StatelessWidget {
  const _ShareButton({required this.name, required this.code});

  final String name;
  final String code;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () async {
        final result = await ShareHelper.instance.refer(name, code);
        if (result.status == ShareResultStatus.success) {
          context.strings.referralSent.showToast();
        }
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
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 30),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
