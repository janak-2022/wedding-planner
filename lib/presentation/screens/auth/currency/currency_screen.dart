import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class CurrencyScreen extends StatelessWidget {
  const CurrencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScaffoldWidget(
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.strings.currencyTitle,
              style: context.textStyles.textStyle28.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 15),
            Text(
              context.strings.currencySubtitle,
              style: context.textStyles.textStyle14,
            ),
            SizedBox(height: 20),
            _LanguageDropDownWidget(),
            SizedBox(height: 20),
            _CurrencyDropDownWidget(),
          ],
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
            return DropDownWidget(
              hintText: 'Select Language',
              value: snapshot,
              items: List<Language>.from(Language.values.map((e) => e)),
              onChanged: (value) {
                if (value != null) {
                  cubit.language.value = value;
                }
              },
              buildItem: (item) {
                return Row(
                  children: [
                    _CountryFlagWidget(countryCode: item.languageCode),
                    const SizedBox(width: 10),
                    Text(item.languageName),
                  ],
                );
              },
            );
          },
        ),
      ],
    );
  }
}

class _CountryFlagWidget extends StatelessWidget {
  final String countryCode;

  const _CountryFlagWidget({required this.countryCode});

  String _countryCodeToEmoji(String code) {
    // Ensure it's uppercase
    final upperCode = code.toUpperCase();

    if (upperCode.length != 2 ||
        upperCode.codeUnitAt(0) < 0x41 ||
        upperCode.codeUnitAt(0) > 0x5A ||
        upperCode.codeUnitAt(1) < 0x41 ||
        upperCode.codeUnitAt(1) > 0x5A) {
      return '🏳️';
    }

    final int first = upperCode.codeUnitAt(0) - 0x41 + 0x1F1E6;
    final int second = upperCode.codeUnitAt(1) - 0x41 + 0x1F1E6;

    return String.fromCharCode(first) + String.fromCharCode(second);
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _countryCodeToEmoji(countryCode),
      style: context.textStyles.textStyle28,
    );
  }
}

class _CurrencyDropDownWidget extends StatelessWidget {
  const _CurrencyDropDownWidget();

  @override
  Widget build(BuildContext context) {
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
        DropDownWidget(
          hintText: 'Select Currency',
          items: ['USD'],
          buildItem: (value) {
            return Text(
              value.toString(),
              style: context.textStyles.textStyle16,
            );
          },
        ),
      ],
    );
  }
}
