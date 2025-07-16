import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'feature_request_cubit.freezed.dart';
part 'feature_request_state.dart';

class FeatureRequestCubit extends Cubit<FeatureRequestState> {
  FeatureRequestCubit() : super(const FeatureRequestState.initial());
  final featureRequestQue1 = TextEditingController();
  final featureRequestQue2 = TextEditingController();
  final featureRequestQue3 = TextEditingController();
}
