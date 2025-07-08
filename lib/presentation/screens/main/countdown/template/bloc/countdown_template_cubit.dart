import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'countdown_template_state.dart';
part 'countdown_template_cubit.freezed.dart';

class CountdownTemplateCubit extends Cubit<CountdownTemplateState> {
  CountdownTemplateCubit() : super(const CountdownTemplateState.initial());

  final data = ValueNotifier<TemplateType?>(null);
  final items = ValueNotifier<List<TemplateType>>(TemplateType.values);

  void init(BuildContext context){
    WidgetsBinding.instance.addPostFrameCallback((_){
      data.value = context.getExtras<TemplateType>();
    });
  }
}
