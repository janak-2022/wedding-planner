import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class SubmitFeedbackScreen extends StatelessWidget {
  const SubmitFeedbackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SubmitFeedbackCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(
        title: context.strings.submitFeedback,
      ),
      body: Container(),
    );
  }
}
