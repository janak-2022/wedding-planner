import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class BlogsDetailsScreen extends StatefulWidget {
  const BlogsDetailsScreen({super.key});

  @override
  State<BlogsDetailsScreen> createState() => _BlogsDetailsScreenState();
}

class _BlogsDetailsScreenState extends State<BlogsDetailsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<TipsCubit>().initBlogs(context);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TipsCubit>();

    return ScaffoldWidget(
      safeArea: false,
      body: ValueListenableBuilder(
        valueListenable: cubit.data,
        builder: (context, snapshot, _) {
          return _BlogContentWidget(data: snapshot);
        },
      ),
    );
  }
}

class _BlogContentWidget extends StatelessWidget {
  const _BlogContentWidget({required this.data});

  final Blog data;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TipsCubit>();

    return NestedScrollView(
      headerSliverBuilder: (context, _) {
        return [
          CollapsibleAppBar(
            titleBuilder: (collapsed) => collapsed ? context.strings.blog : '',
            cover: data.cover,
            expandedHeight: 260,
            expandedForegroundColor: Colors.white,
            collapsedForegroundColor: AppColors.cTextDark,
            onBack: () => context.pop(data),
            actionsBuilder: (_, collapsed) {
              return Row(
                children: [
                  IconButton(
                    onPressed: () => cubit.onShareBlogs(context, data),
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              data.title,
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  context.strings.by.format([data.author]),
                  style: context.textStyles.textStyle12.copyWith(
                    color: AppColors.cTextLight,
                  ),
                ),
                Text(
                  '${data.createdAt?.todMMMYyyy()}',
                  style: context.textStyles.textStyle12,
                ),
              ],
            ),
            SizedBox(height: 16),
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
