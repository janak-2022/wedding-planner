import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class CreateExpenseScreen extends StatefulWidget {
  const CreateExpenseScreen({super.key});

  @override
  State<CreateExpenseScreen> createState() => _CreateExpenseScreenState();
}

class _CreateExpenseScreenState extends State<CreateExpenseScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CreateExpenseCubit>().init(context);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateExpenseCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.budget,
      builder: (context, snapshot, _) {
        return ScaffoldWidget(
          appBar: AppBarWidget(
            title: snapshot != null
                ? snapshot.title
                : context.strings.addExpense,
            onBack: () async {
              /*final result = await showSaveConfirmationAlert(context);
              if (result == true) {
                cubit.onCreateBudget(context);
              } else if (result == false) {
                context.pop(snapshot);
              }*/
              cubit.onCreateBudget(context);
            },
            actions: [
              IconButton(
                icon: Icon(Icons.close_rounded),
                style: IconButton.styleFrom(minimumSize: const Size(40, 40)),
                onPressed: () => context.pop(snapshot),
              ),
            ],
          ),
          body: BlocBuilder<CreateExpenseCubit, CreateExpenseState>(
            buildWhen: (_, state) {
              return state.maybeWhen(submit: () => false, orElse: () => true);
            },
            builder: (_, state) {
              return state.maybeWhen(
                loading: () => Center(child: LoadingWidget()),
                orElse: () => SafeArea(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                    child: Form(
                      key: cubit.formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _BudgetExpanseTitleWidget(),
                          SizedBox(height: 10),
                          _BudgetCategoryWidget(),
                          SizedBox(height: 10),
                          _BudgetAmountWidget(),
                          SizedBox(height: 10),
                          _BudgetPaymentTabsWidget(),
                          SizedBox(height: 10),
                          _BudgetNotesWidget(),
                          SizedBox(height: 10),
                          _BudgetAddAttachmentWidget(),
                          SizedBox(height: 16),
                          _BudgetPaymentWidget(),
                          _BudgetPendingPaymentWidget(),
                          SizedBox(height: 10),
                          _BudgetSupplierWidget(),
                          SizedBox(height: 32),
                          _BudgetBottomBarWidget(),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _BudgetExpanseTitleWidget extends StatelessWidget {
  const _BudgetExpanseTitleWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateExpenseCubit>();

    return InputTextWidget(
      controller: cubit.title,
      hintText: context.strings.expenseTitle,
      prefixIcon: SvgPicture.asset(AppIcons.icTaskTitle),
      textInputAction: TextInputAction.next,
      autoValidateMode: AutovalidateMode.onUserInteraction,
      textCapitalization: TextCapitalization.words,
      inputFormatters: [CapitalizeWordsFormatter()],
      validator: (value) {
        return context.validator.validateEmptyField(
          value,
          context.strings.erTitleEmpty,
        );
      },
    );
  }
}

class _BudgetCategoryWidget extends StatelessWidget {
  const _BudgetCategoryWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateExpenseCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.category,
      builder: (context, snapshot, _) {
        final icon = CategoryIcon.fromName(snapshot?.icon ?? '');

        return InputTextWidget(
          controller: TextEditingController(text: snapshot?.name ?? ''),
          hintText: context.strings.category,
          prefixIcon: icon != null
              ? CategoryIconWidget(icon: icon, size: 24)
              : SvgPicture.asset(AppIcons.icCategory),
          suffixIcon: Icon(Icons.chevron_right_rounded),
          textInputAction: TextInputAction.next,
          onTap: () => cubit.onSelectCategory(context),
        );
      },
    );
  }
}

class _BudgetAmountWidget extends StatelessWidget {
  const _BudgetAmountWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateExpenseCubit>();

    return InputTextWidget(
      controller: cubit.amount,
      hintText: context.strings.budgetAmount,
      prefixIcon: CurrencyIconWidget(),
      textInputAction: TextInputAction.next,
      keyboardType: TextInputType.number,
      autoValidateMode: AutovalidateMode.onUserInteraction,
      validator: (value) {
        return context.validator.validateEmptyField(
          value,
          context.strings.erTitleEmpty,
        );
      },
    );
  }
}

class _BudgetPaymentTabsWidget extends StatelessWidget {
  const _BudgetPaymentTabsWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateExpenseCubit>();

    final segments = [
      SegmentData(title: context.strings.planning),
      SegmentData(title: context.strings.booked),
      SegmentData(title: context.strings.paid),
    ];

    return ValueListenableBuilder(
      valueListenable: cubit.status,
      builder: (context, snapshot, _) {
        return SegmentButtonsWidget(
          selected: snapshot.when(
            planning: () => segments[0],
            booked: () => segments[1],
            paid: () => segments[2],
          ),
          segments: segments,
          validator: (value) {
            return context.validator.validateEmptyField(
              value,
              context.strings.erPaymentTypeEmpty,
            );
          },
          onTabSelected: (value, index) {
            cubit.status.value = BudgetStatus.values[index];
          },
        );
      },
    );
  }
}

class _BudgetNotesWidget extends StatelessWidget {
  const _BudgetNotesWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateExpenseCubit>();

    return InputTextWidget(
      controller: cubit.notes,
      hintText: context.strings.notes,
      prefixIcon: SvgPicture.asset(AppIcons.icNote),
      textInputAction: TextInputAction.next,
      autoValidateMode: AutovalidateMode.onUserInteraction,
    );
  }
}

class _BudgetAddAttachmentWidget extends StatelessWidget {
  const _BudgetAddAttachmentWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateExpenseCubit>();

    return AttachmentWidget(
      attachments: cubit.attachments,
      allowedPDF: true,
      onDelete: (String value, int index) {
        if (value.isLocalFile) {
          final items = [...cubit.attachments.value];
          cubit.attachments.value = items..removeAt(index);
        } else {
          cubit.onDeleteAttachment(context, value);
        }
      },
    );
  }
}

class _BudgetPaymentWidget extends StatelessWidget {
  const _BudgetPaymentWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateExpenseCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.payments,
      builder: (context, snapshot, _) {
        return PaymentsWidget(
          items: snapshot,
          onTap: (item) {
            cubit.showCreatePaymentAlert(
              context,
              status: cubit.status.value,
              item: item,
            );
          },
        );
      },
    );
  }
}

class _BudgetPendingPaymentWidget extends StatelessWidget {
  const _BudgetPendingPaymentWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateExpenseCubit>();
    final pending = cubit.budget.value?.totalPending ?? 0;

    return cubit.budget.value != null
        ? Padding(
            padding: const EdgeInsets.only(top: 10),
            child: SizedBox(
              width: double.infinity,
              child: TextButton.icon(
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.all(12),
                  alignment: Alignment.centerLeft,
                  backgroundColor: Theme.of(context).primaryColor.withAlpha(80),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {},
                icon: SvgPicture.asset(
                  AppIcons.icBudgetActive,
                  colorFilter: ColorFilter.mode(
                    Theme.of(context).primaryColor,
                    BlendMode.srcIn,
                  ),
                ),
                label: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      context.strings.pendingPayment,
                      style: context.textStyles.textStyle12,
                    ),
                    SizedBox(width: 6),
                    ProfileBuilderWidget(
                      builder: (context, data) {
                        return Text(
                          '${pending.toString()}${data.getCurrency().symbol}',
                          style: context.textStyles.textStyle12.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          )
        : SizedBox.shrink();
  }
}

class _BudgetSupplierWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateExpenseCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.supplier,
      builder: (context, snapshot, _) {
        return SizedBox(
          width: double.infinity,
          child: TextButton.icon(
            style: TextButton.styleFrom(
              padding: EdgeInsets.only(
                left: 12,
                top: snapshot != null ? 2 : 12,
                right: 2,
                bottom: snapshot != null ? 2 : 12,
              ),
              alignment: Alignment.centerLeft,
              backgroundColor: Theme.of(context).primaryColor.withAlpha(80),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () => cubit.onLinkSupplier(context),
            icon: SvgPicture.asset(
              AppIcons.icSupplierActive,
              colorFilter: ColorFilter.mode(
                Theme.of(context).primaryColor,
                BlendMode.srcIn,
              ),
            ),
            label: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  snapshot != null
                      ? context.strings.gotoSupplier
                      : context.strings.supplierAlreadyAdded,
                  style: context.textStyles.textStyle12,
                ),
                SizedBox(width: 6),
                Text(
                  snapshot != null
                      ? snapshot.fullName
                      : context.strings.linkNow,
                  style: context.textStyles.textStyle12.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.cBlueColor,
                  ),
                ),
                Spacer(),
                snapshot != null
                    ? IconButton(
                        icon: Icon(
                          Icons.close_rounded,
                          color: AppColors.cTextLight,
                        ),
                        style: IconButton.styleFrom(
                          iconSize: 24,
                          padding: EdgeInsets.symmetric(
                            vertical: 6,
                            horizontal: 6,
                          ),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        padding: EdgeInsets.zero,
                        onPressed: () => cubit.supplier.value = null,
                      )
                    : SizedBox.shrink(),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _BudgetBottomBarWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateExpenseCubit>();

    return BlocBuilder<CreateExpenseCubit, CreateExpenseState>(
      builder: (context, state) {
        return Column(
          children: [
            ButtonWidget.elevated(
              text: context.strings.save,
              state: state.maybeWhen(
                submit: () => ButtonState.loading,
                orElse: () => ButtonState.enable,
              ),
              onPressed: () => cubit.onCreateBudget(context),
              autoResize: false,
            ),
            ...cubit.budget.value != null
                ? [
                    SizedBox(height: 16),
                    DeleteButtonWidget(
                      name: context.strings.deleteExpense,
                      onTap: () async {
                        final result = await showDeleteConfirmationDialog(
                          context,
                          message: context.strings.deleteBudgetMessage,
                        );
                        if (result == true) {
                          cubit.onDeleteBudget(context, cubit.budget.value?.id);
                        }
                      },
                    ),
                  ]
                : [],
          ],
        );
      },
    );
  }
}
