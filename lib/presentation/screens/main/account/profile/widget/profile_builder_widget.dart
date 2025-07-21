import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class ProfileListenerWidget extends StatelessWidget {
  const ProfileListenerWidget({
    super.key,
    required this.listener,
    required this.child,
  });

  final BlocWidgetListener<ProfileState> listener;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileCubit, ProfileState>(
      listenWhen: (previous, current) {
        return current.maybeWhen(success: (data) => true, orElse: () => false);
      },
      listener: listener,
      child: child,
    );
  }
}

class ProfileBuilderWidget extends StatelessWidget {
  const ProfileBuilderWidget({super.key, required this.builder});

  final BlocWidgetBuilder<UserProfile> builder;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      buildWhen: (previous, current) {
        return current.maybeWhen(success: (data) => true, orElse: () => false);
      },
      builder: (context, state) {
        return state.maybeWhen(
          success: (data) => builder.call(context, data),
          orElse: () => SizedBox.shrink(),
        );
      },
    );
  }
}

class CurrencyBuilderWidget extends StatelessWidget {
  const CurrencyBuilderWidget({super.key, required this.builder});

  final BlocWidgetBuilder<Currency> builder;

  @override
  Widget build(BuildContext context) {
    return ProfileBuilderWidget(
      builder: (context, data) => builder.call(context, data.getCurrency()),
    );
  }
}
