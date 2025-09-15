import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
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
    switch (type) {
      case StaticPage.aboutUs:
        return context.strings.aboutUs;
      case StaticPage.privacyPolicy:
        return context.strings.privacyPolicy;
      case StaticPage.termsAndConditions:
        return context.strings.termsConditions;
      default:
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
                  titleBuilder: (collapsed) =>
                      collapsed ? context.strings.aboutUs : '',
                  cover: AppImages.imgAboutUsCover,
                  expandedHeight: 260,
                  expandedForegroundColor: Colors.white,
                  collapsedForegroundColor: AppColors.cTextDark,
                  onBack: () => context.pop(),
                ),
              ],
              body: child ?? const SizedBox.shrink(),
            ),
          );
        }
      },
      child: BlocBuilder<StaticPageCubit, StaticPageState>(
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => const Center(child: LoadingWidget()),
            success: (data) => SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Html(
                data: data.description,
                onLinkTap: Utils().onLinkTap,
                /*style: {
                  "body": Style(fontFamily: AppFonts.nunito),
                  "div": Style(fontFamily: AppFonts.nunito),
                  "h1": Style(fontFamily: AppFonts.nunito),
                  "h3": Style(fontFamily: AppFonts.nunito),
                  "li": Style(fontFamily: AppFonts.nunito),
                  "ol": Style(fontFamily: AppFonts.nunito),
                  "p": Style(fontFamily: AppFonts.nunito),
                  "span": Style(fontFamily: AppFonts.nunito),
                },*/
              ),
            ),
            failed: () => Center(
              child: FirstPageErrorWidget(
                onRetry: () => cubit.init(context),
              ),
            ),
            orElse: () => const SizedBox.shrink(),
          );
        },
      ),
    );
  }
}
