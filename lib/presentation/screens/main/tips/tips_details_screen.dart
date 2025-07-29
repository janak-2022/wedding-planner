import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class TipsDetailsScreen extends StatefulWidget {
  const TipsDetailsScreen({super.key});

  @override
  State<TipsDetailsScreen> createState() => _TipsDetailsScreenState();
}

class _TipsDetailsScreenState extends State<TipsDetailsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<TipsCubit>().init(context);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TipsCubit>();

    return ScaffoldWidget(
      safeArea: false,
      body: BlocBuilder<TipsCubit, TipsState>(
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => Center(child: LoadingWidget()),
            success: () => ValueListenableBuilder(
              valueListenable: cubit.data,
              builder: (context, snapshot, _) {
                return snapshot != null
                    ? _TipsContentWidget(data: snapshot)
                    : SizedBox.shrink();
              },
            ),
            orElse: () => SizedBox.shrink(),
          );
        },
      ),
    );
  }
}

class _TipsContentWidget extends StatelessWidget {
  const _TipsContentWidget({required this.data});

  final Blog data;

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      headerSliverBuilder: (context, _) {
        return [
          CollapsibleAppBar(
            titleBuilder: (_) => data.title,
            cover: data.cover,
            expandedHeight: 260,
            expandedForegroundColor: Colors.white,
            collapsedForegroundColor: AppColors.cTextDark,
            onBack: () => context.pop(data),
          ),
        ];
      },
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${data.title} | ${data.createdAt?.todMMMYyyy()}',
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 10),
            Text(
              data.description,
              style: context.textStyles.textStyle12.copyWith(
                color: AppColors.cTextLight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
