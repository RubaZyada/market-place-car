import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/custom_theme_extension.dart';

class OtpCodeField extends StatefulWidget {
  const OtpCodeField({
    super.key,
    required this.onChanged,
    this.length = 4,
  });

  final ValueChanged<String> onChanged;
  final int length;

  @override
  State<OtpCodeField> createState() => _OtpCodeFieldState();
}

class _OtpCodeFieldState extends State<OtpCodeField> {
  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();

    _controllers = List.generate(
      widget.length,
      (_) => TextEditingController(),
    );

    _focusNodes = List.generate(
      widget.length,
      (_) => FocusNode(),
    );
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }

    for (final focusNode in _focusNodes) {
      focusNode.dispose();
    }

    super.dispose();
  }

  void _notifyCodeChanged() {
    final code = _controllers.map((controller) => controller.text).join();
    widget.onChanged(code);
  }

  void _onChanged(String value, int index) {
    _notifyCodeChanged();

    if (value.isNotEmpty && index < widget.length - 1) {
      _focusNodes[index + 1].requestFocus();
    }
  }

  void _onBackspacePressed(KeyEvent event, int index) {
    if (event is! KeyDownEvent) return;

    final isBackspace = event.logicalKey == LogicalKeyboardKey.backspace;

    if (isBackspace && _controllers[index].text.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
      _controllers[index - 1].clear();
      _notifyCodeChanged();
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const itemSpacing = 14.0;
        final totalSpacing = itemSpacing * (widget.length - 1);

        final fieldWidth = ((constraints.maxWidth - totalSpacing) / widget.length)
            .clamp(64.0, 78.0);

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(widget.length, (index) {
            return SizedBox(
              width: fieldWidth,
              height: 52,
              child: _OtpBox(
                controller: _controllers[index],
                focusNode: _focusNodes[index],
                onChanged: (value) => _onChanged(value, index),
                onKeyEvent: (event) => _onBackspacePressed(event, index),
              ),
            );
          }),
        );
      },
    );
  }
}


class _OtpBox extends StatefulWidget {
  const _OtpBox({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    required this.onKeyEvent,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;
  final ValueChanged<KeyEvent> onKeyEvent;

  @override
  State<_OtpBox> createState() => _OtpBoxState();
}

class _OtpBoxState extends State<_OtpBox> {
  @override
  void initState() {
    super.initState();
    widget.focusNode.addListener(_onFocusChanged);
    widget.controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    widget.focusNode.removeListener(_onFocusChanged);
    widget.controller.removeListener(_onTextChanged);
    super.dispose();
  }

  void _onFocusChanged() {
    setState(() {});
  }

  void _onTextChanged() {
    setState(() {});
  }

  BorderRadius _borderRadiusFromTheme(BuildContext context) {
    final border = Theme.of(context).inputDecorationTheme.enabledBorder;

    if (border is OutlineInputBorder) {
      return border.borderRadius;
    }

    return BorderRadius.circular(8);
  }

  Color _fillColorFromTheme(BuildContext context) {
    return Theme.of(context).inputDecorationTheme.fillColor ??
        context.colorScheme.surface;
  }

  @override
  Widget build(BuildContext context) {
    final hasValue = widget.controller.text.isNotEmpty;
    final isActive = hasValue || widget.focusNode.hasFocus;

    return Focus(
      onKeyEvent: (node, event) {
        widget.onKeyEvent(event);
        return KeyEventResult.ignored;
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: _fillColorFromTheme(context),
          borderRadius: _borderRadiusFromTheme(context),
          border: Border.all(
            color: isActive
                ? context.customColors.success
                : Colors.transparent,
            width: 1,
          ),
        ),
        child: TextFormField(
          controller: widget.controller,
          focusNode: widget.focusNode,
          textAlign: TextAlign.center,
          textAlignVertical: TextAlignVertical.center,
          keyboardType: TextInputType.number,
          maxLength: 1,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
          ],
          style: context.buttonBold16.copyWith(
            color: context.colorScheme.primary,
            height: 1,
          ),
          decoration: const InputDecoration(
            isCollapsed: true,
            counterText: '',
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            errorBorder: InputBorder.none,
            focusedErrorBorder: InputBorder.none,
            disabledBorder: InputBorder.none,
            filled: false,
            fillColor: Colors.transparent,
            contentPadding: EdgeInsets.zero,
          ),
          onChanged: widget.onChanged,
        ),
      ),
    );
  }
}
