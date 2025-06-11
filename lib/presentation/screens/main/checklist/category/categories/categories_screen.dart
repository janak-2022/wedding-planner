import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CategoriesCubit>().init();
  }

  @override
  Widget build(BuildContext context) {
    return ScaffoldWidget(
      appBar: AppBarWidget(
        title: context.strings.category,
        onBack: () => context.pop(),
      ),
      bottomNavigationBar: const _CategoryButtonWidget(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          children: [_CategoriesListWidget(), SizedBox(height: 10)],
        ),
      ),
    );
  }
}

class _CategoriesListWidget extends StatelessWidget {
  const _CategoriesListWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CategoriesCubit>();

    return Expanded(
      child: BlocBuilder<CategoriesCubit, CategoriesState>(
        builder: (context, state) {
          return state.maybeWhen(
            success: (items) => ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, _) => SizedBox(height: 10),
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () => cubit.selected.value = items[index],
                  child: _CategoryItemWidget(item: items[index]),
                );
              },
            ),
            loading: () => Center(child: LoadingWidget()),
            orElse: () => Center(child: LoadingWidget()),
          );
        },
      ),
    );
  }
}

class _CategoryItemWidget extends StatelessWidget {
  const _CategoryItemWidget({required this.item});

  final Category item;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CategoriesCubit>();

    final icon = CategoryIcon.fromName(item.icon);

    return ValueListenableBuilder(
      valueListenable: cubit.selected,
      builder: (context, snapshot, _) {
        return Container(
          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 14),
          decoration: BoxDecoration(
            color: snapshot == item
                ? Theme.of(context).primaryColor.withValues(alpha: 0.1)
                : AppColors.cTabBackground,
            border: Border.all(
              color: snapshot == item
                  ? Theme.of(context).primaryColor
                  : AppColors.cDivider,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: icon != null
                    ? CategoryIconWidget(icon: icon, size: 24)
                    : SvgPicture.asset(AppIcons.icCategory),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  item.name,
                  style: context.textStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              IconButton(
                style: IconButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 6, horizontal: 6),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                icon: SvgPicture.asset(AppIcons.icNote, height: 24, width: 24),
                onPressed: () => cubit.onCreateCategory(context, item: item),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CategoryButtonWidget extends StatelessWidget {
  const _CategoryButtonWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CategoriesCubit>();

    return BlocBuilder<CategoriesCubit, CategoriesState>(
      builder: (context, state) {
        return state.maybeWhen(
          success: (items) => BottomContainerWidget(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DashButtonWidget(
                  autoResize: false,
                  prefixIcon: Icon(Icons.add_circle_outline),
                  text: context.strings.addNewCategory,
                  onPressed: () => cubit.onCreateCategory(context),
                ),
                SizedBox(height: 20),
                ButtonWidget(
                  text: context.strings.save,
                  state: items.isNotEmpty
                      ? ButtonState.enable
                      : ButtonState.disable,
                  onPressed: () {
                    if (cubit.selected.value != null) {
                      context.pop(cubit.selected.value);
                    } else {
                      context.strings.erSelectCategoryInvalid.showToast();
                    }
                  },
                  autoResize: false,
                ),
              ],
            ),
          ),
          orElse: () => SizedBox.shrink(),
        );
        return BottomContainerWidget(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DashButtonWidget(
                autoResize: false,
                prefixIcon: Icon(Icons.add_circle_outline),
                text: context.strings.addNewCategory,
                onPressed: () => cubit.onCreateCategory(context),
              ),
              SizedBox(height: 20),
              ButtonWidget(
                text: context.strings.save,
                onPressed: () {
                  if (cubit.selected.value != null) {
                    context.pop(cubit.selected.value);
                  } else {
                    context.strings.erSelectCategoryInvalid.showToast();
                  }
                },
                autoResize: false,
              ),
            ],
          ),
        );
      },
    );
  }
}
