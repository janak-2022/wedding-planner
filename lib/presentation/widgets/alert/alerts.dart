import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

Future<T?> _showAlert<T>({
  required BuildContext context,
  required Widget child,
}) {
  return showDialog<T>(
    context: context,
    barrierDismissible: false,
    builder: (context) => child,
  );
}

Future<bool?> showConfirmationDialog(
  BuildContext context, {
  String? title,
  required String message,
  String? positiveLabel,
  String? negativeLabel,
}) {
  return _showAlert<bool>(
    context: context,
    child: AlertDialog(
      title: Text(title ?? context.strings.appName),
      content: Text(message),
      titleTextStyle: context.textStyles.textStyle22.copyWith(
        fontWeight: FontWeight.w700,
      ),
      contentTextStyle: context.textStyles.textStyle14.copyWith(
        color: AppColors.cTextLight,
      ),
      backgroundColor: Colors.white,
      titlePadding: EdgeInsets.symmetric(vertical: 16, horizontal: 22),
      contentPadding: EdgeInsets.only(left: 22, right: 22, bottom: 20),
      actionsPadding: EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      actions: [
        Row(
          children: [
            Expanded(
              child: ButtonWidget.outline(
                text: negativeLabel ?? context.strings.no,
                autoResize: false,
                onPressed: () => context.pop(false),
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: ButtonWidget.elevated(
                text: positiveLabel ?? context.strings.yes,
                autoResize: false,
                onPressed: () => context.pop(true),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

Future<bool?> showInformationDialog(
  BuildContext context, {
  required String title,
  required String message,
  String? positiveLabel,
  bool negative = true,
}) {
  return _showAlert<bool>(
    context: context,
    child: AlertDialog(
      icon: DialogIconsWidget(icon: AppIcons.icInformation),
      iconPadding: EdgeInsets.symmetric(vertical: 16),
      title: Text(title, textAlign: TextAlign.center),
      content: Text(message, textAlign: TextAlign.center),
      backgroundColor: Colors.white,
      titlePadding: EdgeInsets.zero,
      contentPadding: EdgeInsets.only(left: 16, top: 5, right: 16, bottom: 20),
      actionsPadding: EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      titleTextStyle: context.textStyles.textStyle22.copyWith(
        fontWeight: FontWeight.w700,
      ),
      contentTextStyle: context.textStyles.textStyle14.copyWith(
        color: AppColors.cTextLight,
      ),
      actions: <Widget>[
        ButtonWidget.elevated(
          text: positiveLabel ?? context.strings.okay,
          autoResize: false,
          onPressed: () {
            context.pop(true);
          },
        ),
      ],
    ),
  );
}

Future<T?> showCustomDialog<T>(
  BuildContext context, {
  Color? iconColor,
  required String icon,
  required String title,
  required String message,
  required Widget actions,
}) {
  return _showAlert<T>(
    context: context,
    child: Dialog(
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.symmetric(horizontal: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DialogIconsWidget(icon: icon, color: iconColor),
                IconButton(
                  icon: Icon(Icons.close_rounded, color: AppColors.cTextLight),
                  style: IconButton.styleFrom(
                    iconSize: 26,
                    padding: EdgeInsets.symmetric(vertical: 6, horizontal: 6),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  onPressed: () => context.pop(),
                ),
              ],
            ),
            SizedBox(height: 10),
            Text(
              title,
              style: context.textStyles.textStyle22.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 6),
            Text(
              message,
              style: context.textStyles.textStyle14.copyWith(
                color: AppColors.cTextLight,
              ),
            ),
            SizedBox(height: 20),
            actions,
          ],
        ),
      ),
    ),
  );
}

Future<bool?> showInvitationInformationDialog(
  BuildContext context, {
  required String message,
}) {
  return showInformationDialog(
    context,
    title: context.strings.information,
    message: message,
    positiveLabel: context.strings.okay,
  );
}

Future<bool?> showTooltipInformationDialog(
  BuildContext context, {
  required String message,
}) {
  return showInformationDialog(
    context,
    title: context.strings.information,
    message: message,
    positiveLabel: context.strings.okay,
  );
}

Future<bool?> showResetConfirmationDialog(
  BuildContext context, {
  required String message,
}) {
  return showCustomDialog(
    context,
    icon: AppIcons.icDelete,
    iconColor: AppColors.cRed,
    title: context.strings.reset,
    message: message,
    actions: Row(
      children: [
        Expanded(
          child: ButtonWidget.outline(
            text: context.strings.cancel,
            autoResize: false,
            onPressed: () => context.pop(false),
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: ButtonWidget.elevated(
            text: context.strings.reset,
            autoResize: false,
            onPressed: () => context.pop(true),
          ),
        ),
      ],
    ),
  );
}

Future<bool?> showDeleteConfirmationDialog(
  BuildContext context, {
  required String message,
}) {
  return showCustomDialog(
    context,
    icon: AppIcons.icDelete,
    iconColor: AppColors.cRed,
    title: context.strings.delete,
    message: message,
    actions: Row(
      children: [
        Expanded(
          child: ButtonWidget.outline(
            text: context.strings.cancel,
            autoResize: false,
            onPressed: () => context.pop(false),
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: ButtonWidget.elevated(
            text: context.strings.delete,
            autoResize: false,
            onPressed: () => context.pop(true),
          ),
        ),
      ],
    ),
  );
}

Future<bool?> showLogoutDialog(BuildContext context) {
  return showCustomDialog(
    context,
    icon: AppIcons.icLogout,
    iconColor: AppColors.cRed,
    title: context.strings.logout,
    message: context.strings.logoutMessage,
    actions: Row(
      children: [
        Expanded(
          child: ButtonWidget.outline(
            text: context.strings.no,
            autoResize: false,
            onPressed: () => context.pop(false),
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: ButtonWidget.elevated(
            text: context.strings.yes,
            autoResize: false,
            onPressed: () => context.pop(true),
          ),
        ),
      ],
    ),
  );
}

Future<bool?> showDeleteAccountDialog(BuildContext context) {
  return showCustomDialog(
    context,
    icon: AppIcons.icDeleteAccount,
    iconColor: AppColors.cRed,
    title: context.strings.deleteAccount,
    message: context.strings.deleteAccountMessage,
    actions: Row(
      children: [
        Expanded(
          child: ButtonWidget.outline(
            text: context.strings.cancel,
            autoResize: false,
            onPressed: () => context.pop(false),
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: ButtonWidget.elevated(
            text: context.strings.yesDelete,
            autoResize: false,
            onPressed: () => context.pop(true),
          ),
        ),
      ],
    ),
  );
}

Future<MenuType?> showMenuDialog(BuildContext context, bool reset) async {
  return await showBottomSheetDialog<MenuType>(
    context,
    child: MenuBottomSheetWidget(reset: reset),
    isScrollControlled: false,
    isDraggable: false,
  );
}

Future<String?> showMoveGuestDialog(
  BuildContext context,
  GuestTabs tab,
  int count,
) async {
  if (tab == GuestTabs.status) {
    final result = await showFixedHeightBottomSheetDialog<Status>(
      context,
      child: GuestStatusMoveWidget(),
      fixedHeight: 450,
    );

    return result?.toJson();
  } else if (tab == GuestTabs.table) {
    final cubit = context.read<TableCubit>();

    final result = await showFixedHeightBottomSheetDialog<DropDown>(
      context,
      child: ItemSelectionBottomSheetWidget(
        icon: AppIcons.icTable,
        items: cubit.items.value,
        showCapacity: true,
        error: context.strings.erSelectTableItemEmpty,
        validate: (value) {
          final available = value.capacity - value.allocated;
          if (available < count) {
            if (available == 0) {
              final values = [value.name];
              final message = context.strings.erTableNoCapacityMessage.format(
                values,
              );
              showInformationDialog(
                context,
                title: context.strings.information,
                message: message,
              );
            } else {
              final values = [value.name, available, count];
              final message = context.strings.erTableCapacityMessage.format(
                values,
              );
              showInformationDialog(
                context,
                title: context.strings.information,
                message: message,
              );
            }
            return false;
          }
          return true;
        },
      ),
      fixedHeight: 500,
    );

    return result?.id;
  } else if (tab == GuestTabs.menu) {
    final cubit = context.read<MenuCubit>();

    final result = await showFixedHeightBottomSheetDialog<DropDown>(
      context,
      child: ItemSelectionBottomSheetWidget(
        icon: AppIcons.icMenu,
        items: cubit.items.value,

        error: context.strings.erSelectMenuItemEmpty,
      ),
      fixedHeight: 500,
    );

    return result?.id;
  } else if (tab == GuestTabs.relationship) {
    final cubit = context.read<RelationshipCubit>();

    final result = await showFixedHeightBottomSheetDialog<DropDown>(
      context,
      child: ItemSelectionBottomSheetWidget(
        icon: AppIcons.icUsers,
        items: cubit.items.value,

        error: context.strings.erSelectRelationshipItemEmpty,
      ),
      fixedHeight: 500,
    );

    return result?.id;
  } else if (tab == GuestTabs.accommodation) {
    final cubit = context.read<AccommodationCubit>();

    final result = await showFixedHeightBottomSheetDialog<DropDown>(
      context,
      child: ItemSelectionBottomSheetWidget(
        icon: AppIcons.icUsers,
        items: cubit.items.value,
        showCapacity: true,
        error: context.strings.erSelectAccommodationItemEmpty,
        validate: (value) {
          final available = value.capacity - value.allocated;
          if (available < count) {
            if (available == 0) {
              final values = [value.name];
              final message = context.strings.erAccommodationNoCapacityMessage
                  .format(values);
              showInformationDialog(
                context,
                title: context.strings.information,
                message: message,
              );
            } else {
              final values = [value.name, available, count];
              final message = context.strings.erAccommodationCapacityMessage
                  .format(values);
              showInformationDialog(
                context,
                title: context.strings.information,
                message: message,
              );
            }
            return false;
          }
          return true;
        },
      ),
      fixedHeight: 500,
    );

    return result?.id;
  }
  return null;
}

Future<String?> showMoveTaskDialog(
  BuildContext context,
  CheckListTabs tab,
) async {
  if (tab == CheckListTabs.status) {
    final result = await showFixedHeightBottomSheetDialog<TaskStatus>(
      context,
      child: ChecklistStatusMoveWidget(),
      fixedHeight: 450,
    );

    return result?.toJson();
  } else if (tab == CheckListTabs.date) {
    final result = await showFixedHeightBottomSheetDialog<DateTime>(
      context,
      child: DateMoveWidget(),
      fixedHeight: 280,
    );

    return result?.toIso8601String();
  } else if (tab == CheckListTabs.category) {
    final cubit = context.read<CategoriesCubit>();

    final result = await showFixedHeightBottomSheetDialog<Category>(
      context,
      child: CategorySelectionBottomSheetWidget(
        items: cubit.items.value,
        error: context.strings.erSelectCategoryItemEmpty,
      ),
      fixedHeight: 500,
    );

    return result?.id;
  } else if (tab == CheckListTabs.priority) {
    final result = await showFixedHeightBottomSheetDialog<TaskPriority>(
      context,
      child: ChecklistPriorityMoveWidget(),
      fixedHeight: 450,
    );

    return result?.toJson();
  }
  return null;
}

Future<String?> showMoveBudgetDialog(
  BuildContext context,
  BudgetTabs tab,
) async {
  if (tab == BudgetTabs.status) {
    final result = await showFixedHeightBottomSheetDialog<BudgetStatus>(
      context,
      child: BudgetStatusMoveWidget(),
      fixedHeight: 450,
    );

    return result?.toJson();
  } else if (tab == BudgetTabs.date) {
    final result = await showFixedHeightBottomSheetDialog<DateTime>(
      context,
      child: DateMoveWidget(),
      fixedHeight: 280,
    );

    return result?.toIso8601String();
  } else if (tab == BudgetTabs.category) {
    final cubit = context.read<CategoriesCubit>();

    final result = await showFixedHeightBottomSheetDialog<Category>(
      context,
      child: CategorySelectionBottomSheetWidget(
        items: cubit.items.value,
        error: context.strings.erSelectCategoryItemEmpty,
      ),
      fixedHeight: 500,
    );

    return result?.id;
  }
  return null;
}

Future<String?> showMoveSupplierDialog(
  BuildContext context,
  SupplierTabs tab,
) async {
  if (tab == SupplierTabs.status) {
    final result = await showFixedHeightBottomSheetDialog<SupplierStatus>(
      context,
      child: SupplierStatusMoveWidget(),
      fixedHeight: 450,
    );

    return result?.toJson();
  } else if (tab == SupplierTabs.category) {
    final cubit = context.read<CategoriesCubit>();

    final result = await showFixedHeightBottomSheetDialog<Category>(
      context,
      child: CategorySelectionBottomSheetWidget(
        items: cubit.items.value,
        error: context.strings.erSelectCategoryItemEmpty,
      ),
      fixedHeight: 500,
    );

    return result?.id;
  } else if (tab == SupplierTabs.favorite) {
    final result = await showConfirmationAlert(
      context,
      title: context.strings.removeFromFavourites,
      message: context.strings.removeFromFavouritesMessage,
    );

    if (result == true) {
      return (!(result ?? false)).toString();
    }
  }
  return null;
}

Future<String?> showDownloadAlert(
  BuildContext context, {
  required String filePath,
  required String fileName,
}) async {
  return _showAlert<String>(
    context: context,
    child: AlertDialog(
      title: Text(context.strings.downloading),
      titleTextStyle: context.textStyles.textStyle22.copyWith(
        fontWeight: FontWeight.w700,
      ),
      backgroundColor: Colors.white,
      titlePadding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      content: DownloaderAlertWidget(filePath: filePath, fileName: fileName),
    ),
  );
}

Future<bool?> showConfirmationAlert(
  BuildContext context, {
  String? title,
  required String message,
}) async {
  return showCustomDialog<bool>(
    context,
    icon: AppIcons.icConfirmation,
    title: title ?? context.strings.confirmation,
    message: message,
    actions: Row(
      children: [
        Expanded(
          child: ButtonWidget.elevated(
            text: context.strings.yes,
            autoResize: false,
            onPressed: () => context.pop(true),
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: ButtonWidget.outline(
            text: context.strings.no,
            autoResize: false,
            onPressed: () => context.pop(false),
          ),
        ),
      ],
    ),
  );
}

Future<int?> showCreateBudgetAlert(
  BuildContext context, {
  String? budget,
}) async {
  return await showFixedHeightBottomSheetDialog<int>(
    context,
    fixedHeight: 250,
    child: CreateBudgetWidget(budget: budget),
  );
}

Future<bool?> showSaveConfirmationAlert(BuildContext context) async {
  return await showConfirmationAlert(
    context,
    message: context.strings.saveConfirmationMessage,
  );
}

void showPurchaseSuccessAlert(BuildContext context) {
  showCustomDialog<void>(
    context,
    icon: AppIcons.icConfirmation,
    title: context.strings.confirmation,
    message: context.strings.paymentSuccessMessage,
    actions: ButtonWidget.elevated(
      text: context.strings.continueTxt,
      autoResize: false,
      onPressed: () => context.pop(false),
    ),
  );
}

void showPurchaseFailedAlert(BuildContext context) {
  showCustomDialog<void>(
    context,
    icon: AppIcons.icStatusDeclined,
    title: context.strings.error,
    message: context.strings.paymentFailedMessage,
    iconColor: AppColors.cRed,
    actions: ButtonWidget.elevated(
      text: context.strings.continueTxt,
      autoResize: false,
      onPressed: () => context.pop(false),
    ),
  );
}
