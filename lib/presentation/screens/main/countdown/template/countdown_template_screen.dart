import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownTemplateScreen extends StatelessWidget {
  const CountdownTemplateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CountdownTemplateCubit>()..init(context);

    return ScaffoldWidget(
      appBar: AppBarWidget(
        title: context.strings.selectTemplate,
        onBack: () => context.pop(context.getExtras<TemplateType>()),
      ),
      bottomNavigationBar: ValueListenableBuilder(
        valueListenable: cubit.data,
        builder: (context, snapshot, _) {
          return BottomContainerWidget(
            child: ButtonWidget.elevated(
              text: context.strings.save,
              state: snapshot != null
                  ? ButtonState.enable
                  : ButtonState.disable,
              onPressed: () => context.pop(cubit.data.value),
            ),
          );
        },
      ),
      body: ValueListenableBuilder(
        valueListenable: cubit.items,
        builder: (context, snapshot, _) {
          return GridView.builder(
            padding: const EdgeInsets.all(20),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.7,
            ),
            itemCount: snapshot.length,
            itemBuilder: (context, index) {
              if (snapshot[index] != TemplateType.none) {
                return _CoverImageWidget(
                  key: ValueKey(index),
                  item: snapshot[index],
                );
              }
              return SizedBox.shrink();
            },
          );
        },
      ),
    );
  }
}

class _CoverImageWidget extends StatelessWidget {
  const _CoverImageWidget({super.key, required this.item});

  final TemplateType item;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CountdownTemplateCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.data,
      builder: (context, snapshot, _) {
        return InkWell(
          splashColor: Colors.transparent,
          onTap: () => cubit.data.value = item,
          child: Stack(
            children: [
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(item.cover, fit: BoxFit.cover),
                ),
              ),
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.5),
                      ],
                    ),
                  ),
                ),
              ),
              snapshot == item
                  ? Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 6,
                        horizontal: 6,
                      ),
                      child: SvgPicture.asset(
                        AppIcons.icCheckboxSelected,
                        width: 26,
                        height: 26,
                      ),
                    )
                  : SizedBox.shrink(),
            ],
          ),
        );
      },
    );
  }
}
