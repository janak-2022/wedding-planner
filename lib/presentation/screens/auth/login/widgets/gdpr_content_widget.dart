import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class GDPRContentWidget extends StatefulWidget {
  const GDPRContentWidget({required this.isAgreeToGDPR});

  final ValueNotifier<bool> isAgreeToGDPR;

  @override
  State<GDPRContentWidget> createState() => _GDPRContentWidgetState();
}

class _GDPRContentWidgetState extends State<GDPRContentWidget> {
  final _gdprTapRecognizer = TapGestureRecognizer();
  final _termsTapRecognizer = TapGestureRecognizer();

  @override
  void initState() {
    super.initState();
    _gdprTapRecognizer..onTap = () => _onGotoPrivacyPolicy(context);
    _termsTapRecognizer..onTap = () => _onGotoTermsAndCondition(context);
  }

  @override
  void dispose() {
    _gdprTapRecognizer.dispose();
    _termsTapRecognizer.dispose();
    super.dispose();
  }

  void _onGotoPrivacyPolicy(BuildContext context) {
    StaticPageRoute($extra: StaticPage.privacyPolicy).push<void>(context);
    widget.isAgreeToGDPR.value = true;
  }

  void _onGotoTermsAndCondition(BuildContext context) {
    StaticPageRoute($extra: StaticPage.termsAndConditions).push<void>(context);
    widget.isAgreeToGDPR.value = true;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: widget.isAgreeToGDPR,
      builder: (context, snapshot, _) {
        return TextButton(
          onPressed: () => widget.isAgreeToGDPR.value = !snapshot,
          style: TextButton.styleFrom(
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            padding: EdgeInsets.fromLTRB(0, 6, 50, 6),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CheckboxWidget(
                value: snapshot,
                onChanged: (value) => widget.isAgreeToGDPR.value = !snapshot,
              ),
              SizedBox(width: 10),
              Expanded(
                child: RichText(
                  text: TextSpan(
                    style: context.textStyles.textStyle16.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.cTextDark,
                    ),
                    children: [
                      TextSpan(text: context.strings.agreeTo),
                      TextSpan(text: ' '),
                      TextSpan(
                        text: context.strings.gdpr,
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: AppColors.greenPrimary,
                        ),
                        recognizer: _gdprTapRecognizer,
                      ),
                      TextSpan(text: ' '),
                      TextSpan(
                        text: context.strings.termsConditions,
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: AppColors.greenPrimary,
                        ),
                        recognizer: _termsTapRecognizer,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
