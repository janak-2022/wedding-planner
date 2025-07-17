import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart' show Html;
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class StaticPageScreen extends StatefulWidget {
  const StaticPageScreen({super.key});

  @override
  State<StaticPageScreen> createState() => _StaticPageScreenState();
}

class _StaticPageScreenState extends State<StaticPageScreen> {
  @override
  void initState() {
    super.initState();
    context.read<StaticPageCubit>().init(context);
  }

  String _getTitle(BuildContext context, StaticPage type) {
    if (type == StaticPage.aboutUs) {
      return context.strings.aboutUs;
    } else if (type == StaticPage.privacyPolicy) {
      return context.strings.privacyPolicy;
    } else if (type == StaticPage.termsAndConditions) {
      return context.strings.termsConditions;
    } else {
      return context.strings.appName;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<StaticPageCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.type,
      builder: (context, snapshot, child) {
        if (snapshot != StaticPage.aboutUs) {
          return ScaffoldWidget(
            appBar: AppBarWidget(title: _getTitle(context, snapshot)),
            body: child ?? SizedBox.shrink(),
          );
        } else {
          return ScaffoldWidget(
            safeArea: false,
            body: NestedScrollView(
              headerSliverBuilder: (context, _) => [
                CollapsibleAppBar(
                  titleBuilder: (_) => '',
                  cover: AppImages.imgAboutUsCover,
                  expandedHeight: 260,
                  expandedForegroundColor: Colors.white,
                  collapsedForegroundColor: AppColors.cTextDark,
                  onBack: () => context.pop(),
                ),
              ],
              body: child ?? SizedBox.shrink(),
            ),
          );
        }
      },
      child: BlocBuilder<StaticPageCubit, StaticPageState>(
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => Center(child: LoadingWidget()),
            success: (data) => _StaticPageContentWidget(data: data),
            orElse: () => SizedBox.shrink(),
          );
        },
      ),
    );
  }
}

class _StaticPageContentWidget extends StatelessWidget {
  const _StaticPageContentWidget({required this.data});

  final StaticPageData data;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<StaticPageCubit>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ValueListenableBuilder(
            valueListenable: cubit.type,
            builder: (context, snapshot, child) {
              if (snapshot == StaticPage.aboutUs) {
                return Text(
                  context.strings.aboutUs,
                  style: context.textStyles.textStyle28.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                );
              } else {
                return SizedBox.shrink();
              }
            },
          ),
          Html(
            data: data.description,
            onLinkTap: onLinkTap,
          ),
        ],
      ),
    );
  }
}
