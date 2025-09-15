import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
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
    context.read<TipsCubit>().initTips(context);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TipsCubit>();

    return BlocBuilder<TipsCubit, TipsState>(
      buildWhen: (_, state) =>
          state.maybeWhen(refresh: () => false, orElse: () => true),
      builder: (context, state) => ScaffoldWidget(
        safeArea: false,
        appBar: state.maybeWhen(
          success: () => null,
          orElse: () => AppBarWidget(
            automaticallyDrawer: true,
            title: context.strings.usefulInformation,
          ),
        ),
        body: state.maybeWhen(
          loading: () => Center(child: LoadingWidget()),
          success: () => ValueListenableBuilder(
            valueListenable: cubit.data,
            builder: (context, snapshot, _) {
              return _TipsContentWidget(data: snapshot);
            },
          ),
          orElse: () => SizedBox.shrink(),
        ),
      ),
    );
  }
}

class _TipsContentWidget extends StatelessWidget {
  const _TipsContentWidget({required this.data});

  final Blog data;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TipsCubit>();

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
            actionsBuilder: (_, collapsed) {
              return Row(
                children: [
                  IconButton(
                    onPressed: () => cubit.onFavourite(context, data),
                    icon: SvgPicture.asset(
                      data.favorite
                          ? AppIcons.icHeartFill
                          : AppIcons.icHeartOutline,
                      colorFilter: ColorFilter.mode(
                        data.favorite
                            ? AppColors.greenPrimary
                            : collapsed
                            ? AppColors.cTextDark
                            : Colors.white,
                        BlendMode.srcATop,
                      ),
                    ),
                    style: IconButton.styleFrom(
                      minimumSize: const Size(40, 40),
                      padding: EdgeInsets.zero,
                    ),
                  ),
                  IconButton(
                    onPressed: () => cubit.onShareTips(context, data),
                    icon: SvgPicture.asset(
                      AppIcons.icShare,
                      colorFilter: ColorFilter.mode(
                        collapsed ? AppColors.cTextDark : Colors.white,
                        BlendMode.srcATop,
                      ),
                    ),
                    style: IconButton.styleFrom(
                      minimumSize: const Size(40, 40),
                      padding: EdgeInsets.zero,
                    ),
                  ),
                  SizedBox(width: 10),
                ],
              );
            },
          ),
        ];
      },
      body: RefreshIndicator(
        onRefresh: () async => await cubit.getTipsDetails(refresh: true),
        child: SingleChildScrollView(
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
      ),
    );
  }
}
