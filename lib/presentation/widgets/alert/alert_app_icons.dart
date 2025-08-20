import 'package:flutter/material.dart';
import 'package:flutter_dynamic_icon_plus/flutter_dynamic_icon_plus.dart';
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
  final icon = ValueNotifier(IconType.green);

  @override
  void initState() {
    super.initState();
    FlutterDynamicIconPlus.alternateIconName.then((icon) {
      if (icon != null) {
        this.icon.value = IconType.values.firstWhere((e) => e.name == icon);
      }
    });
  }

  Future<void> _onChangeAppIcon(String? name) async {
    if (await FlutterDynamicIconPlus.supportsAlternateIcons) {
      await FlutterDynamicIconPlus.setAlternateIconName(iconName: name);
      logger.fine("Current icon: ${await FlutterDynamicIconPlus.alternateIconName}");
    } else {
      logger.fine('Dynamic App Icon Not Supported.');
    }
  }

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
              SizedBox(height: 20),
              ListView.separated(
                itemCount: IconType.values.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                separatorBuilder: (_, _) => SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final item = IconType.values[index];

                  return InkWell(
                    splashColor: Colors.transparent,
                    onTap: () => icon.value = item,
                    child: _IconsWidget(icon: item, selected: snapshot == item),
                  );
                },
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
                    onPressed: () async {
                      if (snapshot != IconType.green) {
                        _onChangeAppIcon(snapshot.name);
                      } else {
                        _onChangeAppIcon(null);
                      }
                      context.pop();
                    },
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
    required this.icon,
    this.selected = false,
  });

  final IconType icon;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 40),
        ClipRRect(
          clipBehavior: Clip.hardEdge,
          borderRadius: BorderRadius.circular(28),
          child: Image.asset(
            icon.icon,
            width: 56,
            height: 56,
            fit: BoxFit.fill,
          ),
        ),
        SizedBox(width: 16),
        Text(
          icon.title,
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
    );
  }
}
