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
            onBack: () => context.pop(snapshot),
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
        return InputTextWidget(
          controller: TextEditingController(text: snapshot?.name ?? ''),
          hintText: context.strings.category,
          prefixIcon: SvgPicture.asset(AppIcons.icCategory),
          suffixIcon: Icon(Icons.chevron_right_rounded),
          textInputAction: TextInputAction.next,
          autoValidateMode: AutovalidateMode.onUserInteraction,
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
      SegmentData(title: context.strings.paid),
      SegmentData(title: context.strings.booked),
      SegmentData(title: context.strings.planning),
    ];

    return ValueListenableBuilder(
      valueListenable: cubit.status,
      builder: (context, snapshot, _) {
        return SegmentButtonsWidget(
          selected: snapshot?.when(
            paid: () => segments[0],
            booked: () => segments[1],
            planning: () => segments[2],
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
      foregroundColor: Theme.of(context).primaryColorDark,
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
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Text(
                  context.strings.payment,
                  style: context.textStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: 4),
                InfoIconWidget(size: 16, onTap: () {}),
              ],
            ),
            SizedBox(height: 10),
            ContainerWidget(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ...snapshot.isNotEmpty
                      ? [
                          ListView.separated(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: snapshot.length,
                            separatorBuilder: (_, _) =>
                                Divider(height: 20, thickness: 1),
                            itemBuilder: (context, index) {
                              return _BudgetPaymentItems(snapshot[index]);
                            },
                          ),
                          SizedBox(height: 16),
                        ]
                      : [],
                  TextButton.icon(
                    onPressed: () => cubit.showCreatePaymentAlert(context),
                    label: Text(context.strings.addInstallment),
                    icon: Icon(Icons.add_circle_outline),
                    style: TextButton.styleFrom(
                      iconSize: 20,
                      foregroundColor: Theme.of(context).primaryColorDark,
                      textStyle: context.textStyles.textStyle16.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
          ],
        );
      },
    );
  }
}

class _BudgetPaymentItems extends StatelessWidget {
  const _BudgetPaymentItems(this.item);

  final PaymentParam item;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateExpenseCubit>();

    return InkWell(
      splashColor: Colors.transparent,
      onTap: () => cubit.showCreatePaymentAlert(context, item: item),
      child: Row(
        children: [
          SvgPicture.asset(AppIcons.icMoney, width: 20, height: 20),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.title,
                style: context.textStyles.textStyle14.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                item.dueDate?.todMMMYy() ?? '',
                style: context.textStyles.textStyle14.copyWith(
                  color: AppColors.cTextLight,
                ),
              ),
            ],
          ),
          Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SizedBox(
                width: 70,
                child:
                    item.status?.when(
                      paid: () => ColoredLabelWidget(
                        text: context.strings.paid,
                        background: Theme.of(context).primaryColor,
                        foreground: Colors.white,
                      ),
                      pending: () => ColoredLabelWidget(
                        text: context.strings.pending,
                        background: Theme.of(
                          context,
                        ).primaryColor.withAlpha(150),
                        foreground: AppColors.pinkPrimaryDark,
                      ),
                    ) ??
                    SizedBox.shrink(),
              ),
              SizedBox(height: 6),
              Row(
                children: [
                  Text(
                    item.amount.toString(),
                    style: context.textStyles.textStyle12.copyWith(
                      fontWeight: FontWeight.w500,
                      height: 1,
                    ),
                  ),
                  CurrencyIconWidget(size: 12, color: AppColors.cTextDark),
                ],
              ),
            ],
          ),
          const SizedBox(width: 10),
          Icon(Icons.chevron_right_rounded, color: AppColors.cInputIcon),
        ],
      ),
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
            child: ContainerWidget(
              padding: const EdgeInsets.all(12),
              background: Theme.of(context).primaryColor.withAlpha(100),
              child: Row(
                children: [
                  SvgPicture.asset(
                    AppIcons.icBudgetActive,
                    colorFilter: ColorFilter.mode(
                      Theme.of(context).primaryColor,
                      BlendMode.srcIn,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    context.strings.pendingPayment,
                    style: context.textStyles.textStyle12,
                  ),

                  Row(
                    children: [
                      Text(
                        pending.toString(),
                        style: context.textStyles.textStyle12.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      CurrencyIconWidget(size: 12, color: AppColors.cTextDark),
                    ],
                  ),
                ],
              ),
            ),
          )
        : SizedBox.shrink();
  }
}

class _BudgetSupplierWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      padding: const EdgeInsets.all(12),
      background: Theme.of(context).primaryColor.withAlpha(100),
      child: Row(
        children: [
          SvgPicture.asset(
            AppIcons.icSupplierActive,
            colorFilter: ColorFilter.mode(
              Theme.of(context).primaryColor,
              BlendMode.srcIn,
            ),
          ),
          const SizedBox(width: 10),
          Text('Go to Supplier ', style: context.textStyles.textStyle12),
          Text(
            'Cinderella Dresses',
            style: context.textStyles.textStyle12.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.cBlueColor,
            ),
          ),
        ],
      ),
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
            ButtonWidget(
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
                    TextButton.icon(
                      label: Text(context.strings.deleteExpense),
                      icon: SvgPicture.asset(
                        AppIcons.icDelete,
                        width: 18,
                        height: 18,
                        colorFilter: ColorFilter.mode(
                          AppColors.cRed,
                          BlendMode.srcIn,
                        ),
                      ),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.cRed,
                        textStyle: context.textStyles.textStyle16.copyWith(
                          fontWeight: FontWeight.w500,
                          height: 1.5,
                        ),
                        iconColor: AppColors.cRed,
                      ),
                      onPressed: () async {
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
