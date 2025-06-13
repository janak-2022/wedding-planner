import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class SearchInputWidget extends StatefulWidget {
  const SearchInputWidget({
    super.key,
    required this.hintText,
    required this.onSearch,
  });

  final String hintText;
  final ValueChanged<String?> onSearch;

  @override
  State<SearchInputWidget> createState() => _SearchInputWidgetState();
}

class _SearchInputWidgetState extends State<SearchInputWidget> {
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.search,
      onFieldSubmitted: (value) {
        if (value.trim().isNotEmpty) {
          widget.onSearch(value.trim());
        }
      },
      maxLength: 48,
      autofocus: true,
      cursorHeight: 16,
      style: context.textStyles.textStyle16.copyWith(
        fontWeight: FontWeight.w500,
        height: 1.8,
      ),
      onTapOutside: (event) {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      decoration: InputDecoration(
        counterText: '',
        isCollapsed: true,
        hintText: widget.hintText,
        fillColor: AppColors.cTabBackground,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        prefixIcon: SvgPicture.asset(
          AppIcons.icSearchBar,
          colorFilter: ColorFilter.mode(AppColors.cTextLight, BlendMode.srcIn),
        ),
        suffixIcon: ValueListenableBuilder(
          valueListenable: controller,
          builder: (context, snapshot, _) {
            return snapshot.text.isNotEmpty
                ? IconButton(
                    icon: Icon(
                      Icons.close_rounded,
                      color: AppColors.cTextLight,
                    ),
                    onPressed: () {
                      controller.clear();
                      widget.onSearch(null);
                    },
                  )
                : SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
