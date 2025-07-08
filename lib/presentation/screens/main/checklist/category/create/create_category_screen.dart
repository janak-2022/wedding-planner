import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class CreateCategoryScreen extends StatefulWidget {
  const CreateCategoryScreen({super.key});

  @override
  State<CreateCategoryScreen> createState() => _CreateCategoryScreenState();
}

class _CreateCategoryScreenState extends State<CreateCategoryScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CreateCategoryCubit>().init(context);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateCategoryCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.item,
      builder: (context, snapshot, _) {
        return ScaffoldWidget(
          appBar: AppBarWidget(
            title: snapshot?.id?.isNotEmpty ?? false
                ? context.strings.editCategory
                : context.strings.addNewCategory,
          ),
          bottomNavigationBar: _BottomButtonWidget(item: snapshot),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Form(
              key: cubit.formKey,
              child: Column(
                children: [
                  _CategoryNameWidget(),
                  const SizedBox(height: 20),
                  Expanded(child: _CategoryListWidget()),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _CategoryNameWidget extends StatelessWidget {
  const _CategoryNameWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateCategoryCubit>();

    return InputTextWidget(
      controller: cubit.name,
      hintText: context.strings.categoryName,
      prefixIcon: SvgPicture.asset(AppIcons.icCategoryName),
      textInputAction: TextInputAction.next,
      textCapitalization: TextCapitalization.words,
      inputFormatters: [CapitalizeWordsFormatter()],
      validator: (value) => context.validator.validateEmptyField(
        value,
        context.strings.erCategoryNameEmpty,
      ),
    );
  }
}

class _CategoryListWidget extends StatelessWidget {
  const _CategoryListWidget();

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: IconsCategory.values.length,
      separatorBuilder: (context, index) {
        return SizedBox(height: 20);
      },
      itemBuilder: (context, index) {
        final item = IconsCategory.values[index];
        return _CategoryItemWidget(item: item);
      },
    );
  }
}

class _CategoryItemWidget extends StatelessWidget {
  const _CategoryItemWidget({required this.item});

  final IconsCategory item;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateCategoryCubit>();

    final icons = CategoryIcon.values
        .where((icon) => icon.category == item)
        .toList();

    if (icons.isEmpty) return const SizedBox();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.displayName,
          style: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 10),
        BorderedContainerWidget(
          padding: EdgeInsets.symmetric(vertical: 6, horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(icons.length, (index) {
              return ValueListenableBuilder(
                valueListenable: cubit.icon,
                builder: (context, snapshot, child) {
                  return InkWell(
                    splashColor: Colors.transparent,
                    onTap: () {
                      cubit.icon.value = icons[index];
                      cubit.name.text = item.displayName;
                    },
                    child: ContainerWidget(
                      borderRadius: BorderRadius.circular(26),
                      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                      background: icons[index] == snapshot
                          ? Theme.of(context).primaryColor.getColorShade(10)
                          : AppColors.cToggleBackground,
                      child: child ?? SizedBox.shrink(),
                    ),
                  );
                },
                child: CategoryIconWidget(icon: icons[index], size: 22),
              );
            }),
          ),
        ),
      ],
    );
  }
}

class _BottomButtonWidget extends StatelessWidget {
  const _BottomButtonWidget({this.item});
  final Category? item;

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<CreateCategoryCubit>();

    return BottomContainerWidget(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          ButtonWidget.elevated(
            text: context.strings.save,
            state: cubit.state.maybeWhen(
              loading: () => ButtonState.loading,
              orElse: () => ButtonState.enable,
            ),
            onPressed: () {
              if (item?.id?.isNotEmpty ?? false) {
                cubit.onUpdateCategory(context);
              } else {
                cubit.onCreateCategory(context);
              }
            },
            autoResize: false,
          ),
          ...item?.id?.isNotEmpty ?? false
              ? [
                  SizedBox(height: 20),
                  TextButton.icon(
                    label: Text(context.strings.deleteCategory),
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
                    onPressed: () {
                      cubit.onDeleteCategory(context, item?.id ?? '');
                    },
                  ),
                ]
              : [],
        ],
      ),
    );
  }
}
