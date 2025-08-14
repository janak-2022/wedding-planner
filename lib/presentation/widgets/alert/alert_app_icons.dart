import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

Future<void> showAppIconsAlert(BuildContext context) async {
  await showDialog<void>(
    context: context,
    barrierDismissible: true,
    builder: (context) => Dialog(
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.symmetric(horizontal: 30),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: _AppIconsWidget(),
    ),
  );
}

class _AppIconsWidget extends StatefulWidget {
  const _AppIconsWidget();

  @override
  State<_AppIconsWidget> createState() => _AppIconsWidgetState();
}

class _AppIconsWidgetState extends State<_AppIconsWidget> {
  final icon = ValueNotifier('Icon 1');

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      child: ValueListenableBuilder(
        valueListenable: icon,
        builder: (context, snapshot, _) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SizedBox(width: 10),
                  Text(
                    context.strings.changeAppIcon,
                    style: context.textStyles.textStyle22.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Spacer(),
                  IconButton(
                    icon: Icon(
                      Icons.close_rounded,
                      color: AppColors.cTextLight,
                    ),
                    style: IconButton.styleFrom(
                      iconSize: 20,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(color: Colors.black12, width: 0.5),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () => context.pop(),
                  ),
                ],
              ),
              SizedBox(height: 30),
              _IconsWidget(
                name: 'Icon 1',
                background: AppColors.greenPrimary,
                selected: snapshot == 'Icon 1',
                onTap: () => icon.value = 'Icon 1',
              ),
              SizedBox(height: 10),
              _IconsWidget(
                name: 'Icon 2',
                background: AppColors.bluePrimary,
                selected: snapshot == 'Icon 2',
                onTap: () => icon.value = 'Icon 2',
              ),
              SizedBox(height: 10),
              _IconsWidget(
                name: 'Icon 3',
                background: AppColors.pinkPrimary,
                selected: snapshot == 'Icon 3',
                onTap: () => icon.value = 'Icon 3',
              ),
              SizedBox(height: 10),
              _IconsWidget(
                name: 'Icon 4',
                background: AppColors.orangePrimary,
                selected: snapshot == 'Icon 4',
                onTap: () => icon.value = 'Icon 4',
              ),
              SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.all(6),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  clipBehavior: Clip.hardEdge,
                  child: ButtonWidget.elevated(
                    text: context.strings.save,
                    autoResize: false,
                    onPressed: () => context.pop(),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _IconsWidget extends StatelessWidget {
  const _IconsWidget({
    required this.name,
    required this.background,
    this.selected = false,
    required this.onTap,
  });

  final String name;
  final Color background;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      onTap: () => onTap(),
      child: Row(
        children: [
          SizedBox(width: 10),
          Container(
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(25),
            ),
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            child: Image.asset(AppIcons.icAppLogo, width: 30, height: 30),
          ),
          SizedBox(width: 10),
          Text(
            name,
            style: context.textStyles.textStyle20.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          Spacer(),
          IgnorePointer(
            child: CheckboxWidget(
              value: selected,
              size: 30,
              onChanged: (value) {},
            ),
          ),
          SizedBox(width: 10),
        ],
      ),
    );
  }
}
