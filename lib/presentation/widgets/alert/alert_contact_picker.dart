import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

enum ContactType { contact, manually, none }

Future<ContactType?> showContactAlert(BuildContext context) {
  return showCupertinoModalPopup<ContactType>(
    context: context,
    builder: (context) => CupertinoActionSheet(
      actions: [
        CupertinoActionSheetAction(
          onPressed: () => context.pop(ContactType.contact),
          child: Text(
            context.strings.addFromContact,
            style: context.textStyles.textStyle18,
          ),
        ),
        CupertinoActionSheetAction(
          onPressed: () => context.pop(ContactType.manually),
          child: Text(
            context.strings.addManually,
            style: context.textStyles.textStyle18,
          ),
        ),
      ],
      cancelButton: SizedBox(
        height: 55,
        child: CupertinoActionSheetAction(
          isDefaultAction: true,
          onPressed: () => context.pop(ContactType.none),
          child: Text(
            context.strings.cancel,
            style: context.textStyles.textStyle18.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.cRed,
            ),
          ),
        ),
      ),
    ),
  );
}
