import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class MarkupEditorWidget extends StatelessWidget {
  const MarkupEditorWidget({required this.controller, super.key});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final focusNode = FocusNode();

    return Column(
      children: [
        Expanded(
          child: TextFormField(
            focusNode: focusNode,
            controller: controller,
            keyboardType: TextInputType.multiline,
            textInputAction: TextInputAction.newline,
            // Ensures Enter key is available
            maxLines: null,
            cursorHeight: 16,
            expands: true,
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
              hintText: context.strings.noteHints,
              fillColor: Colors.transparent,
              border: const OutlineInputBorder(borderSide: BorderSide.none),
              enabledBorder: const OutlineInputBorder(
                borderSide: BorderSide.none,
              ),
              focusedBorder: const OutlineInputBorder(
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 10,
                horizontal: 10,
              ),
            ),
          ),
        ),
        const Divider(),
        _MarkupActionsWidget(controller: controller, focusNode: focusNode),
      ],
    );
  }
}

class _MarkupActionsWidget extends StatelessWidget {
  const _MarkupActionsWidget({
    required this.controller,
    required this.focusNode,
    super.key,
  });

  final TextEditingController controller;
  final FocusNode focusNode;

  void _wrapSelection(String left, String right, {String placeholder = ''}) {
    final text = controller.text;
    final selection = controller.selection;

    if (!selection.isValid) {
      final offset = selection.baseOffset < 0
          ? text.length
          : selection.baseOffset;
      final newText =
          text.substring(0, offset) +
          left +
          placeholder +
          right +
          '\n\n' +
          text.substring(offset);
      controller.value = controller.value.copyWith(
        text: newText,
        selection: TextSelection.collapsed(offset: offset + left.length),
      );
    } else {
      final selectedText = selection.textInside(text);
      final before = selection.textBefore(text);
      final after = selection.textAfter(text);
      final newText = '$before$left$selectedText$right\n\n$after';
      final newBaseOffset = selection.baseOffset + left.length;
      final newExtentOffset = newBaseOffset + selectedText.length;

      controller.value = controller.value.copyWith(
        text: newText,
        selection: TextSelection(
          baseOffset: newBaseOffset,
          extentOffset: newExtentOffset,
        ),
      );
    }
    focusNode.requestFocus();
  }

  void _applyHeading(int level) {
    final prefix = '${'#' * level} ';
    final text = controller.text;
    final selection = controller.selection;

    if (!selection.isValid) return;

    final lines = text.split('\n');
    int currentLineStart = 0;
    int currentLineIndex = 0;

    for (int i = 0; i < lines.length; i++) {
      final line = lines[i];
      final lineEnd = currentLineStart + line.length;

      if (selection.start >= currentLineStart && selection.start <= lineEnd) {
        currentLineIndex = i;
        break;
      }
      currentLineStart = lineEnd + 1;
    }

    final originalLine = lines[currentLineIndex];
    final trimmedLine = originalLine.trimLeft();
    final indent = originalLine.length - trimmedLine.length;

    // Remove existing heading markers if present
    final cleanLine = trimmedLine.replaceFirst(RegExp(r'^#+ '), '');
    final newLine = '${' ' * indent}$prefix$cleanLine';
    lines[currentLineIndex] = newLine;

    final newText = lines.join('\n');
    // Move cursor to start of next line or end of text
    final newOffset = currentLineIndex < lines.length - 1
        ? newText.indexOf(lines[currentLineIndex + 1])
        : newText.length;

    controller.value = controller.value.copyWith(
      text: newText,
      selection: TextSelection.collapsed(offset: newOffset),
    );

    focusNode.requestFocus();
  }

  void _applyUnorderedList() {
    final text = controller.text;
    final selection = controller.selection;

    if (!selection.isValid) return;

    final lines = text.split('\n');
    int currentLineStart = 0;
    int currentLineIndex = 0;

    for (int i = 0; i < lines.length; i++) {
      final line = lines[i];
      final lineEnd = currentLineStart + line.length;

      if (selection.start >= currentLineStart && selection.start <= lineEnd) {
        currentLineIndex = i;
        break;
      }
      currentLineStart = lineEnd + 1;
    }

    final originalLine = lines[currentLineIndex];
    final trimmedLine = originalLine.trimLeft();
    final indent = originalLine.length - trimmedLine.length;

    // Remove existing list marker if present
    final cleanLine = trimmedLine.replaceFirst(RegExp(r'^- '), '');
    final newLine = '${' ' * indent}- $cleanLine';
    lines[currentLineIndex] = newLine;

    final newText = lines.join('\n');
    final newOffset = newText.indexOf(newLine) + newLine.length;

    controller.value = controller.value.copyWith(
      text: newText,
      selection: TextSelection.collapsed(offset: newOffset),
    );

    focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        PopupMenuButton<int>(
          onSelected: (level) => _applyHeading(level),
          itemBuilder: (context) => List.generate(6, (index) {
            final level = index + 1;
            return PopupMenuItem<int>(
              value: level,
              child: Text('Heading $level'),
            );
          }),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SvgPicture.asset(
              AppIcons.icFormatFontSize,
              height: 26,
              width: 26,
            ),
          ),
        ),
        IconButton(
          onPressed: () =>
              _wrapSelection('<u>', '</u>', placeholder: 'underlined text'),
          icon: SvgPicture.asset(AppIcons.icFormatFontUnderline),
          style: IconButton.styleFrom(
            foregroundColor: AppColors.cTextDark,
            padding: const EdgeInsets.all(16),
            iconSize: 26,
          ),
        ),
        IconButton(
          onPressed: () => _wrapSelection('**', '**', placeholder: 'bold'),
          icon: SvgPicture.asset(AppIcons.icFormatFontBold),
          style: IconButton.styleFrom(
            foregroundColor: AppColors.cTextDark,
            padding: const EdgeInsets.all(16),
            iconSize: 26,
          ),
        ),
        IconButton(
          onPressed: () => _wrapSelection('_', '_', placeholder: 'italic'),
          icon: SvgPicture.asset(AppIcons.icFormatFontItalic),
          style: IconButton.styleFrom(
            foregroundColor: AppColors.cTextDark,
            padding: const EdgeInsets.all(16),
            iconSize: 26,
          ),
        ),
        IconButton(
          onPressed: _applyUnorderedList,
          icon: SvgPicture.asset(AppIcons.icFormatFontList),
          style: IconButton.styleFrom(
            foregroundColor: AppColors.cTextDark,
            padding: const EdgeInsets.all(16),
            iconSize: 26,
          ),
        ),
      ],
    );
  }
}
