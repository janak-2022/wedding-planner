import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'create_expance_state.dart';
part 'create_expance_cubit.freezed.dart';

class CreateExpenseCubit extends Cubit<CreateExpanceState> {
  CreateExpenseCubit() : super(const CreateExpanceState.initial());

  final expenseTitle = TextEditingController();
  final budgetAmount = TextEditingController();
  final category = TextEditingController();
  final notes = TextEditingController();
  final type = ValueNotifier<PaymentType?>(null);
  final attachments = ValueNotifier<List<String>>([]);

  final title = TextEditingController();



  Future<void> navigateToCategoryScreen(BuildContext context) async {
    final result = await CategoriesRoute().push<Category?>(context);
    if (result != null) {
      category.text = result.name;
    }
  }
}
