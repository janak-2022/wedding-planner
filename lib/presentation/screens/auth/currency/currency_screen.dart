import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class CurrencyScreen extends StatelessWidget {
  const CurrencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CurrencyCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(),
      bottomNavigationBar: BottomContainerWidget(
        child: ButtonWidget(
          text: context.strings.savePreferences,
          onPressed: () => cubit.onSavePreferences(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        child: Form(
          key: cubit.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.strings.currencyTitle,
                style: context.textStyles.textStyle28.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 10),
              Text(
                context.strings.currencySubtitle,
                style: context.textStyles.textStyle14,
              ),
              SizedBox(height: 30),
              _LanguageDropDownWidget(),
              SizedBox(height: 16),
              _CurrencyDropDownWidget(),
            ],
          ),
        ),
      ),
    );
  }
}

class _LanguageDropDownWidget extends StatelessWidget {
  const _LanguageDropDownWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CurrencyCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.strings.language,
          style: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 10),
        ValueListenableBuilder(
          valueListenable: cubit.language,
          builder: (context, snapshot, _) {
            return CustomDropdownButton2<Language>(
              value: snapshot,
              hint: context.strings.selectLanguage,
              dropdownItems: List<Language>.from(Language.values.map((e) => e)),
              itemBuilder: (item) {
                return Row(
                  children: [
                    Text(
                      item.flag,
                      style: context.textStyles.textStyle28.copyWith(height: 1),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      item.languageName,
                      style: context.textStyles.textStyle16.copyWith(
                        fontWeight: FontWeight.w500,
                        color:
                            snapshot == item
                                ? AppColors.cTextDark
                                : AppColors.cTextLight,
                      ),
                    ),
                  ],
                );
              },
              validator: (item) {
                return item == null ? context.strings.erLanguageEmpty : null;
              },
              onChanged: (item) {
                if (item != null) {
                  cubit.language.value = item;
                }
              },
            );
          },
        ),
      ],
    );
  }
}

class _CurrencyDropDownWidget extends StatelessWidget {
  const _CurrencyDropDownWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CurrencyCubit>();

    return Theme(
      data: Theme.of(context).copyWith(
        dialogTheme: DialogThemeData(
          backgroundColor: Colors.white,
          insetPadding: EdgeInsets.symmetric(horizontal: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
        ),
        colorScheme: ColorScheme.light(
          primary: Colors.blue,
          onPrimary: Colors.white,
          onSurface: Colors.black,
        ),
      ),
      child: Container(),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.strings.currency,
          style: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 10),
        ValueListenableBuilder(
          valueListenable: cubit.currency,
          builder: (context, snapshot, _) {
            return CustomDropdownButton2<Currency>(
              value: snapshot,
              hint: context.strings.selectCurrency,
              dropdownItems: List<Currency>.from(Currency.values.map((e) => e)),
              itemBuilder: (item) {
                return SizedBox(
                  width: double.infinity,
                  child: Text(
                    item.display,
                    style: context.textStyles.textStyle16.copyWith(
                      fontWeight: FontWeight.w500,
                      color:
                          snapshot == item
                              ? AppColors.cTextDark
                              : AppColors.cTextLight,
                    ),
                  ),
                );
              },
              validator: (item) {
                return item == null ? context.strings.erCurrencyEmpty : null;
              },
              onChanged: (item) {
                if (item != null) {
                  cubit.currency.value = item;
                }
              },
            );
          },
        ),
      ],
    );
  }
}
