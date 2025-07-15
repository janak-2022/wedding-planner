import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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

  String _getTitle(BuildContext context, StaticPageType type) {
    if (type == StaticPageType.aboutUs) {
      return context.strings.aboutUs;
    } else if (type == StaticPageType.privacyPolicy) {
      return context.strings.privacyPolicy;
    } else if (type == StaticPageType.termsAndCondition) {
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
        return ScaffoldWidget(
          appBar: AppBarWidget(title: _getTitle(context, snapshot)),
          body: child ?? SizedBox.shrink(),
        );
      },
      child: BlocBuilder<StaticPageCubit, StaticPageState>(
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => Center(child: LoadingWidget()),
            success: () => _StaticPageContentWidget(),
            orElse: () => SizedBox.shrink(),
          );
        },
      ),
    );
  }
}

class _StaticPageContentWidget extends StatelessWidget {
  const _StaticPageContentWidget();

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
