import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:market_place_car/core/theme/custom_theme_extension.dart';
// AppBarTheme = الشكل العام للأب بار
// SliverAppBar = يستخدم نفس الثيم بدون ما نكرر الألوان والخطوط
// Reusable Sliver AppBar = نستخدمه في الصفحات اللي فيها scroll


class AppSliverAppBar extends StatelessWidget {
  const AppSliverAppBar({
    super.key,
    this.title,
    this.onBackPressed,
    this.showBackButton = true,
    this.pinned = true,
    this.actions,
  });

  final String? title;
  final VoidCallback? onBackPressed;
  final bool showBackButton;
  final bool pinned;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: pinned,
      floating: false,
      snap: false,

    //  toolbarHeight: 72,
      automaticallyImplyLeading: false,
      leadingWidth: showBackButton ? 65 : 0,
      leading: showBackButton
          ? Padding(
              padding: const EdgeInsetsDirectional.only(start: 16,top: 16 ),
              child: _AppBackButton(
                onPressed: onBackPressed,
              ),
            )
          : null,
      title: title == null || title!.isEmpty ? null : Text(title!),
      actions: actions,
    );
  }
}

class _AppBackButton extends StatelessWidget {
  const _AppBackButton({
    this.onPressed,
  });

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed ?? () => context.pop(),
      style: IconButton.styleFrom(
        backgroundColor: context.colorScheme.surface,
        foregroundColor: context.colorScheme.primary,
        fixedSize: const Size(36, 36),
        minimumSize: const Size(36, 36),
        maximumSize: const Size(36, 36),
        padding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      icon: const Icon(
        Icons.arrow_back_ios_new_rounded,
        size: 18,
      ),
    );
  }
}