import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class SupplierSortFilterWidget extends StatefulWidget {
  const SupplierSortFilterWidget({required this.data});

  final SupplierFilterData data;

  @override
  State<SupplierSortFilterWidget> createState() =>
      _SupplierSortFilterWidgetState();
}

class _SupplierSortFilterWidgetState extends State<SupplierSortFilterWidget> {
  final data = ValueNotifier<SupplierFilterData>(SupplierFilterData());

  @override
  void initState() {
    super.initState();
    data.value = widget.data;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 20),
          Text(
            context.strings.sortAndFilter,
            style: context.textStyles.textStyle24.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 20),
          Expanded(
            child: ValueListenableBuilder(
              valueListenable: data,
              builder: (context, snapshot, _) {
                return SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _SupplierSortByWidget(
                        data: snapshot.sortBy,
                        onUpdate: (value) {
                          if (snapshot.sortBy == value) {
                            data.value = snapshot.copyWith(sortBy: null);
                          } else {
                            data.value = snapshot.copyWith(sortBy: value);
                          }
                        },
                      ),
                      SizedBox(height: 16),
                      _StatusFilterWidget(
                        item: snapshot.status,
                        onSelect: (value) {
                          if (snapshot.status == value) {
                            data.value = snapshot.copyWith(status: null);
                          } else {
                            data.value = snapshot.copyWith(status: value);
                          }
                        },
                      ),
                      SizedBox(height: 16),
                      _PaymentFilterWidget(
                        item: snapshot.payment,
                        onSelect: (value) {
                          if (snapshot.payment == value) {
                            data.value = snapshot.copyWith(payment: null);
                          } else {
                            data.value = snapshot.copyWith(payment: value);
                          }
                        },
                      ),
                      SizedBox(height: 16),
                      _CategoryFilterWidget(
                        item: snapshot.category,
                        onSelect: (value) {
                          if (snapshot.category == value) {
                            data.value = snapshot.copyWith(category: null);
                          } else {
                            data.value = snapshot.copyWith(category: value);
                          }
                        },
                      ),
                      SizedBox(height: 16),
                      _RatingFilterWidget(
                        item: snapshot.rating,
                        onChange: (values) {
                          data.value = snapshot.copyWith(rating: values);
                        },
                      ),
                      SizedBox(height: 16),
                      _PriceRangeWidget(
                        item: snapshot.price,
                        onChange: (values) {
                          data.value = snapshot.copyWith(price: values);
                        },
                      ),
                      SizedBox(height: 30),
                    ],
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 20),
          Row(
            children: [
              SizedBox(width: 20),
              Expanded(
                child: ButtonWidget.outline(
                  text: context.strings.reset,
                  autoResize: false,
                  onPressed: () => data.value = SupplierFilterData(),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: ButtonWidget.elevated(
                  text: context.strings.apply,
                  autoResize: false,
                  onPressed: () => context.pop(data.value),
                ),
              ),
              SizedBox(width: 20),
            ],
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _SupplierSortByWidget extends StatelessWidget {
  const _SupplierSortByWidget({this.data, required this.onUpdate});

  final DropDown? data;
  final void Function(DropDown? value) onUpdate;

  @override
  Widget build(BuildContext context) {
    final List<DropDown> guests = [
      DropDown(id: '1', name: context.strings.sortNewestFirst),
      DropDown(id: '2', name: context.strings.sortOldestFirst),
      DropDown(id: '3', name: context.strings.sortNameAToZ),
      DropDown(id: '4', name: context.strings.sortNameZToA),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.strings.sortBy,
          style: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 10),
        CustomFormDropdownButton2<DropDown>(
          value: data,
          dropdownItems: guests,
          hint: context.strings.sortByHint,
          onChanged: (value) => onUpdate.call(value),
          itemBuilder: (item, index) {
            return Row(
              children: [
                Text(item.name, style: context.textStyles.textStyle16),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _StatusFilterWidget extends StatelessWidget {
  const _StatusFilterWidget({this.item, required this.onSelect});

  final SupplierStatus? item;
  final void Function(SupplierStatus value) onSelect;

  @override
  Widget build(BuildContext context) {
    final segments = [
      SegmentData(title: context.strings.identified),
      SegmentData(title: context.strings.requested),
      SegmentData(title: context.strings.rejected),
      SegmentData(title: context.strings.booked),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.strings.filter,
          style: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 10),
        SegmentButtonsWidget(
          selected: item?.when(
            identified: () => segments[0],
            requested: () => segments[1],
            rejected: () => segments[2],
            booked: () => segments[3],
          ),
          segments: segments,
          onTabSelected: (value, index) =>
              onSelect.call(SupplierStatus.values[index]),
        ),
      ],
    );
  }
}

class _PaymentFilterWidget extends StatelessWidget {
  const _PaymentFilterWidget({this.item, required this.onSelect});

  final PaymentType? item;
  final void Function(PaymentType value) onSelect;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.strings.payment,
          style: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 10),
        Row(
          children: [
            _buildDueStatusOption(
              context,
              status: PaymentType.noPayment,
              selected: item == PaymentType.noPayment,
              onSelect: onSelect,
            ),
            SizedBox(width: 10),
            _buildDueStatusOption(
              context,
              status: PaymentType.partialPayment,
              selected: item == PaymentType.partialPayment,
              onSelect: onSelect,
            ),
            SizedBox(width: 10),
            _buildDueStatusOption(
              context,
              status: PaymentType.fullPayment,
              selected: item == PaymentType.fullPayment,
              onSelect: onSelect,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDueStatusOption(
    BuildContext context, {
    required PaymentType status,
    required bool selected,
    required void Function(PaymentType) onSelect,
  }) {
    return Expanded(
      child: InkWell(
        splashColor: Colors.transparent,
        onTap: () => onSelect.call(status),
        child: Container(
          height: 45,
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          decoration: BoxDecoration(
            color: selected
                ? Theme.of(context).primaryColor
                : AppColors.cTabBackground,
            borderRadius: BorderRadius.circular(10),
          ),
          alignment: Alignment.center,
          child: AutoSizeText(
            status.when(
              noPayment: () => context.strings.noPayment,
              partialPayment: () => context.strings.partial,
              fullPayment: () => context.strings.fullPayment,
            ),
            style: context.textStyles.textStyle14.copyWith(
              fontWeight: FontWeight.w600,
              color: selected ? Colors.white : AppColors.cTextLight,
            ),
            minFontSize: 10,
            maxFontSize: 14,
            maxLines: 1,
          ),
        ),
      ),
    );
  }
}

class _CategoryFilterWidget extends StatelessWidget {
  const _CategoryFilterWidget({this.item, required this.onSelect});

  final Category? item;
  final void Function(Category? value) onSelect;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CategoriesCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.items,
      builder: (context, snapshot, _) {
        return CustomFormDropdownButton2<Category>(
          hint: context.strings.selectCategory,
          value: item,
          hintIcon: SvgPicture.asset(AppIcons.icCategory),
          dropdownItems: snapshot,
          onChanged: (value) => onSelect.call(value),
          itemBuilder: (item, index) {
            final icons = CategoryIcon.fromName(item.icon);

            return Row(
              children: [
                icons != null
                    ? CategoryIconWidget(icon: icons, size: 24)
                    : SvgPicture.asset(AppIcons.icCategory),
                const SizedBox(width: 10),
                Text(item.name, style: context.textStyles.textStyle16),
              ],
            );
          },
          selectedItemBuilder: (item, index) {
            final icons = CategoryIcon.fromName(item.icon);

            return Row(
              children: [
                icons != null
                    ? CategoryIconWidget(icon: icons)
                    : SvgPicture.asset(AppIcons.icCategory),
                const SizedBox(width: 10),
                Text(item.name, style: context.textStyles.textStyle16),
              ],
            );
          },
        );
      },
    );
  }
}

class _RatingFilterWidget extends StatelessWidget {
  const _RatingFilterWidget({required this.item, required this.onChange});

  final Range item;
  final void Function(Range value) onChange;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.strings.rating,
          style: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 10),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(Constants.rating.max + 1, (i) {
              return Text(
                '$i',
                style: context.textStyles.textStyle12.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              );
            }),
          ),
        ),
        SizedBox(height: 5),
        RangeSlider(
          values: RangeValues(item.min.toDouble(), item.max.toDouble()),
          min: Constants.rating.min.toDouble(),
          max: Constants.rating.max.toDouble(),
          divisions: Constants.rating.max,
          onChanged: (RangeValues values) {
            onChange.call(
              Range(min: values.start.toInt(), max: values.end.toInt()),
            );
          },
        ),
      ],
    );
  }
}

class _PriceRangeWidget extends StatelessWidget {
  const _PriceRangeWidget({required this.item, required this.onChange});

  final Range item;
  final void Function(Range value) onChange;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.strings.price,
          style: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 10),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 6),
          child: ProfileBuilderWidget(
            builder: (context, data) {
              return Text(
                '${data.getCurrency().symbol}${item.min} - ${data.getCurrency().symbol}${item.max}',
                style: context.textStyles.textStyle12.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              );
            },
          ),
        ),
        SizedBox(height: 5),
        RangeSlider(
          values: RangeValues(item.min.toDouble(), item.max.toDouble()),
          min: Constants.budget.min.toDouble(),
          max: Constants.budget.max.toDouble(),
          divisions: Constants.budget.max,
          onChanged: (RangeValues values) {
            onChange.call(
              Range(min: values.start.toInt(), max: values.end.toInt()),
            );
          },
        ),
      ],
    );
  }
}
