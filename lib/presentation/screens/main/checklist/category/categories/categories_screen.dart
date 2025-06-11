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
    return Expanded(
      child: BlocBuilder<CategoriesCubit, CategoriesState>(
        builder: (context, state) {
          return state.maybeWhen(
            success: (items) => ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, _) => SizedBox(height: 10),
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () => context.pop(items[index]),
                  child: _CategoryItemWidget(category: items[index]),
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
  const _CategoryItemWidget({required this.category});

  final Category category;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CategoriesCubit>();

    final icon = CategoryIcon.fromName(category.icon);

    return ContainerWidget(
      background: AppColors.cTabBackground,
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 14),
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
              category.name,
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
            onPressed: () => cubit.onCreateCategory(context, item: category),
          ),
        ],
      ),
    );
  }
}

class _CategoryButtonWidget extends StatelessWidget {
  const _CategoryButtonWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CategoriesCubit>();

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
            onPressed: () {},
            autoResize: false,
          ),
        ],
      ),
    );
  }
}
