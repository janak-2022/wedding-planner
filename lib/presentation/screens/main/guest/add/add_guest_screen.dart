import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:perfect_wedding_planner/index.dart';
import 'package:dotted_border/dotted_border.dart';

class AddGuestScreen extends StatefulWidget {
  const AddGuestScreen({super.key});

  @override
  State<AddGuestScreen> createState() => _AddGuestScreenState();
}

class _AddGuestScreenState extends State<AddGuestScreen> {
  bool showMore = true;
  int selectedSegment = 0;
  final List<String> segments = ['Adult', 'Child', 'Baby'];

  // Dropdown values
  String? selectedTable;
  String? selectedMenu;
  String? selectedEvent;
  String? selectedAccommodation;
  final List<String> tableItems = ['Table 1', 'Table 2', 'Table 3'];
  final List<String> menuItems = ['Veg', 'Non-Veg', 'Vegan'];
  final List<String> eventItems = ['Sangeet', 'Mehendi', 'Reception'];
  final List<String> accommodationItems = ['Hotel A', 'Hotel B', 'Hotel C'];

  // Add a local variable for relationship dropdown
  String? selectedRelationship;
  final List<String> relationshipItems = [
    'Family',
    'Friend',
    'Colleague',
    'Other',
  ];

  // Tag management
  List<String> tags = ['Mandatory', 'Optional'];
  final TextEditingController _tagController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return ScaffoldWidget(
      appBar: AppBarWidget(
        title: 'Add Guest',
        //actions: [
        // IconButton(
        //   icon: Icon(Icons.close),
        //   onPressed: () => Navigator.pop(context),
        // ),
        // ],
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 400),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name fields
                  Row(
                    children: [
                      Expanded(
                        child: InputTextWidget(
                          controller: TextEditingController(),
                          hintText: context.strings.firstName,
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: InputTextWidget(
                          controller: TextEditingController(),
                          hintText: context.strings.lastName,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  // Status Tabs
                  _StatusTabs(),
                  SizedBox(height: 12),
                  // Less/More toggle
                  GestureDetector(
                    onTap: () => setState(() => showMore = !showMore),
                    child: Row(
                      children: [
                        Text(
                          showMore
                              ? context.strings.less
                              : context.strings.more,
                          style: context.textStyles.textStyle16.copyWith(
                            color: AppColors.cTextBlue,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Icon(
                          showMore ? Icons.expand_less : Icons.expand_more,
                          color: AppColors.cTextBlue,
                          size: 18,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                  if (showMore) ...[
                    // Age, Gender, Adult/Child/Baby
                    Row(
                      children: [
                        Expanded(
                          child: InputTextWidget(
                            controller: TextEditingController(),
                            hintText: context.strings.age,
                            prefixIcon: Icon(Icons.cake_outlined),
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(child: _GenderSelector()),
                      ],
                    ),
                    SizedBox(height: 10),
                    // Segmented control for Adult/Child/Baby
                    Container(
                      width: double.infinity,
                      child: _SegmentedSelector(
                        segments: segments,
                        selected: selectedSegment,
                        onChanged: (i) => setState(() => selectedSegment = i),
                      ),
                    ),
                    SizedBox(height: 10),
                    // Table, Menu, Additional Event
                    CustomDropdownButton2<String>(
                      hint: context.strings.table,
                      value: selectedTable,
                      dropdownItems: tableItems,
                      onChanged: (val) => setState(() => selectedTable = val),
                      itemBuilder:
                          (item) =>
                              Text(item, style: context.textStyles.textStyle16),
                    ),
                    SizedBox(height: 8),
                    CustomDropdownButton2<String>(
                      hint: context.strings.menu,
                      value: selectedMenu,
                      dropdownItems: menuItems,
                      onChanged: (val) => setState(() => selectedMenu = val),
                      itemBuilder:
                          (item) =>
                              Text(item, style: context.textStyles.textStyle16),
                    ),
                    SizedBox(height: 8),
                    CustomDropdownButton2<String>(
                      hint: context.strings.additionalEvent,
                      value: selectedEvent,
                      dropdownItems: eventItems,
                      onChanged: (val) => setState(() => selectedEvent = val),
                      itemBuilder:
                          (item) =>
                              Text(item, style: context.textStyles.textStyle16),
                    ),
                    SizedBox(height: 12),
                  ],
                  // Tags
                  Row(
                    children: [
                      Text(
                        context.strings.tags,
                        style: context.textStyles.textStyle16.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.info_outline,
                        size: 16,
                        color: AppColors.cTextBlue,
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final tag in tags)
                        _TagChip(
                          label: tag,
                          isAdd: false,
                          onRemove: () {
                            setState(() => tags.remove(tag));
                          },
                        ),
                      _TagChip(
                        label: context.strings.addTag,
                        isAdd: true,
                        onAdd: () async {
                          final newTag = await showDialog<String>(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                title: Text(context.strings.addTag),
                                content: TextField(
                                  controller: _tagController,
                                  autofocus: true,
                                  decoration: InputDecoration(
                                    hintText: 'Tag name',
                                  ),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: Text(
                                      'Cancel',
                                      style: context.textStyles.textStyle16,
                                    ),
                                  ),
                                  TextButton(
                                    onPressed:
                                        () => Navigator.pop(
                                          context,
                                          _tagController.text.trim(),
                                        ),
                                    child: Text(
                                      'Add',
                                      style: context.textStyles.textStyle16,
                                    ),
                                  ),
                                ],
                              );
                            },
                          );
                          if (newTag != null &&
                              newTag.isNotEmpty &&
                              !tags.contains(newTag)) {
                            setState(() => tags.add(newTag));
                          }
                          _tagController.clear();
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  // Add Companion
                  SizedBox(
                    width: 200,
                    child: ButtonWidget.elevated(
                      text: context.strings.addCompanion,
                      onPressed: () {},
                    ),
                  ),
                  SizedBox(height: 12),
                  // Relationship, Address, Notes, Accommodation
                  CustomDropdownButton2<String>(
                    hint: context.strings.relationship,
                    value: selectedRelationship,
                    dropdownItems: relationshipItems,
                    onChanged:
                        (val) => setState(() => selectedRelationship = val),
                    itemBuilder:
                        (item) =>
                            Text(item, style: context.textStyles.textStyle16),
                  ),
                  SizedBox(height: 8),
                  InputTextWidget(
                    controller: TextEditingController(),
                    hintText: context.strings.address,
                    prefixIcon: Icon(Icons.location_on_outlined),
                  ),
                  SizedBox(height: 8),
                  InputTextWidget(
                    controller: TextEditingController(),
                    hintText: context.strings.notes,
                    prefixIcon: Icon(Icons.edit_outlined),
                  ),
                  SizedBox(height: 8),
                  CustomDropdownButton2<String>(
                    hint: context.strings.accommodation,
                    value: selectedAccommodation,
                    dropdownItems: accommodationItems,
                    onChanged:
                        (val) => setState(() => selectedAccommodation = val),
                    itemBuilder:
                        (item) =>
                            Text(item, style: context.textStyles.textStyle16),
                  ),
                  SizedBox(height: 12),
                  // Add New Field (dotted border)
                  _DashedBorderButton(
                    onTap: () {},
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add_circle, color: AppColors.cTextBlue),
                        SizedBox(width: 8),
                        Text(
                          context.strings.addNewField,
                          style: context.textStyles.textStyle16.copyWith(
                            color: AppColors.cTextBlue,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  // Gifts Section
                  Row(
                    children: [
                      Text(
                        context.strings.gifts,
                        style: context.textStyles.textStyle16.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Icon(Icons.expand_less, size: 18),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: InputTextWidget(
                          controller: TextEditingController(),
                          hintText: context.strings.description,
                          prefixIcon: Icon(Icons.card_giftcard_outlined),
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: InputTextWidget(
                          controller: TextEditingController(),
                          hintText: context.strings.value,
                          prefixIcon: Icon(Icons.euro),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.bluePrimary,
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.add,
                          color: AppColors.bluePrimary,
                          size: 18,
                        ),
                      ),
                    ),
                    label: Text(
                      context.strings.addAttachment,
                      style: context.textStyles.textStyle16.copyWith(
                        color: AppColors.cTextBlue,
                      ),
                    ),
                  ),
                  SizedBox(height: 18),
                  // Add Button
                  ButtonWidget.elevated(
                    text: context.strings.add,
                    onPressed: () {},
                    autoResize: false,
                  ),
                  SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}

class _StatusTabs extends StatefulWidget {
  @override
  State<_StatusTabs> createState() => _StatusTabsState();
}

class _StatusTabsState extends State<_StatusTabs> {
  int selected = 0;
  final tabs = ['To Invited', 'Invited', 'Declined', 'Attending'];
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Color(0xFFE6E6E6)),
      ),
      child: Row(
        children: List.generate(tabs.length * 2 - 1, (i) {
          if (i.isOdd) {
            // Divider between segments
            return Container(width: 1, height: 28, color: Color(0xFFE6E6E6));
          }
          final index = i ~/ 2;
          final isSelected = selected == index;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => selected = index),
              child: Container(
                margin: EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: isSelected ? Color(0xFFEAF1FA) : Colors.transparent,
                  borderRadius: BorderRadius.circular(6),
                ),
                alignment: Alignment.center,
                child: Text(
                  tabs[index],
                  style: TextStyle(
                    color: isSelected ? AppColors.cTextBlue : Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _GenderSelector extends StatefulWidget {
  @override
  State<_GenderSelector> createState() => _GenderSelectorState();
}

class _GenderSelectorState extends State<_GenderSelector> {
  int selected = 0;
  final genders = [
    {'icon': Icons.male, 'label': 'M'},
    {'icon': Icons.female, 'label': 'F'},
    {'icon': Icons.transgender, 'label': 'D'},
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Color(0xFFE6E6E6)),
      ),
      child: Row(
        children: List.generate(genders.length * 2 - 1, (i) {
          if (i.isOdd) {
            // Divider between segments
            return Container(width: 1, height: 28, color: Color(0xFFE6E6E6));
          }
          final index = i ~/ 2;
          final isSelected = selected == index;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => selected = index),
              child: Container(
                margin: EdgeInsets.zero,
                decoration: BoxDecoration(
                  color: isSelected ? Color(0xFFEAF1FA) : Colors.transparent,
                  //  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      genders[index]['label'] as String,
                      style: context.textStyles.textStyle16.copyWith(
                        color:
                            isSelected ? AppColors.cTextBlue : Colors.black87,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(
                      genders[index]['icon'] as IconData,
                      color: isSelected ? AppColors.cTextBlue : Colors.black87,
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _SegmentedSelector extends StatelessWidget {
  final List<String> segments;
  final int selected;
  final ValueChanged<int> onChanged;
  const _SegmentedSelector({
    required this.segments,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Color(0xFFE6E6E6)),
      ),
      child: Row(
        children: List.generate(segments.length * 2 - 1, (i) {
          if (i.isOdd) {
            // Divider between segments
            return Container(width: 1, height: 28, color: Color(0xFFE6E6E6));
          }
          final index = i ~/ 2;
          final isSelected = selected == index;
          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(index),
              child: Container(
                margin: EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: isSelected ? Color(0xFFEAF1FA) : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Text(
                  segments[index],
                  style: context.textStyles.textStyle16.copyWith(
                    color: isSelected ? AppColors.cTextBlue : Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _DropdownTile extends StatelessWidget {
  final IconData icon;
  final String label;
  const _DropdownTile({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          SizedBox(width: 12),
          Icon(icon, color: Colors.grey[700], size: 20),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
          ),
          Icon(Icons.keyboard_arrow_down, color: Colors.grey[700]),
          SizedBox(width: 12),
        ],
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  final String label;
  final bool isAdd;
  final VoidCallback? onRemove;
  final VoidCallback? onAdd;
  const _TagChip({
    required this.label,
    this.isAdd = false,
    this.onRemove,
    this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor = AppColors.cTextBlue;
    final bgColor = isAdd ? Colors.transparent : AppColors.cToggleBackground;

    final chipContent = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: context.textStyles.textStyle16.copyWith(
            color: AppColors.cTextBlue,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(width: 8),
        GestureDetector(
          onTap: isAdd ? onAdd : onRemove,
          child: Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: AppColors.cTextBlue,
              shape: BoxShape.circle,
            ),
            child: Icon(
              isAdd ? Icons.add : Icons.close,
              color: Colors.white,
              size: 16,
            ),
          ),
        ),
      ],
    );

    if (isAdd) {
      // Dotted border for Add Tag
      return DottedBorder(
        color: borderColor,
        borderType: BorderType.RRect,
        radius: Radius.circular(22),
        dashPattern: [4, 3],
        strokeWidth: 1.5,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          color: Colors.transparent,
          child: chipContent,
        ),
      );
    } else {
      // Filled for normal tags
      return Container(
        margin: EdgeInsets.symmetric(vertical: 4),
        padding: EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.cTextBlue.withAlpha(20),
          borderRadius: BorderRadius.circular(22),
        ),
        child: chipContent,
      );
    }
  }
}

class _DashedBorderButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  const _DashedBorderButton({required this.child, this.onTap});
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DashedBorderPainter(),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 16),
          alignment: Alignment.center,
          child: child,
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint =
        Paint()
          ..color = AppColors.bluePrimary
          ..strokeWidth = 1
          ..style = PaintingStyle.stroke;
    const dashWidth = 6.0;
    const dashSpace = 4.0;
    final double x = 0;
    final double y = 0;
    final double w = size.width;
    final double h = size.height;
    // Top
    _drawDashedLine(
      canvas,
      Offset(x, y),
      Offset(x + w, y),
      paint,
      dashWidth,
      dashSpace,
    );
    // Right
    _drawDashedLine(
      canvas,
      Offset(x + w, y),
      Offset(x + w, y + h),
      paint,
      dashWidth,
      dashSpace,
    );
    // Bottom
    _drawDashedLine(
      canvas,
      Offset(x + w, y + h),
      Offset(x, y + h),
      paint,
      dashWidth,
      dashSpace,
    );
    // Left
    _drawDashedLine(
      canvas,
      Offset(x, y + h),
      Offset(x, y),
      paint,
      dashWidth,
      dashSpace,
    );
  }

  void _drawDashedLine(
    Canvas canvas,
    Offset start,
    Offset end,
    Paint paint,
    double dashWidth,
    double dashSpace,
  ) {
    double dx = end.dx - start.dx;
    double dy = end.dy - start.dy;
    double distance = math.sqrt(dx * dx + dy * dy);
    double dashCount = distance / (dashWidth + dashSpace);
    double x = start.dx;
    double y = start.dy;
    double stepX = dx / dashCount;
    double stepY = dy / dashCount;
    for (int i = 0; i < dashCount; i++) {
      final x2 = x + stepX * (dashWidth / (dashWidth + dashSpace));
      final y2 = y + stepY * (dashWidth / (dashWidth + dashSpace));
      canvas.drawLine(Offset(x, y), Offset(x2, y2), paint);
      x += stepX;
      y += stepY;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
