import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class FaqsScreen extends StatefulWidget {
  const FaqsScreen({super.key});

  @override
  State<FaqsScreen> createState() => _FaqsScreenState();
}

class _FaqsScreenState extends State<FaqsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<FaqsCubit>().init();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<FaqsCubit>();

    return ScaffoldWidget(
      backgroundColor: AppColors.cTabBackground,
      appBar: AppBarWidget(title: context.strings.faqs),
      body: BlocBuilder<FaqsCubit, FaqsState>(
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => Center(child: LoadingWidget()),
            success: (items) => items.isNotEmpty
                ? SingleChildScrollView(
                    padding: EdgeInsets.all(20),
                    child: Column(),
                  )
                : Center(
                    child: NoDataFoundWidget(
                      image: AppImages.imgNoCountdown,
                      title: context.strings.noHomeTitle,
                      description: context.strings.noFaqsDescription,
                    ),
                  ),
            failed: (message) => Center(
              child: FirstPageErrorWidget(
                onRetry: () => cubit.init(),
              ),
            ),
            orElse: () => SizedBox.shrink(),
          );
        },
      ),
    );
  }
}
