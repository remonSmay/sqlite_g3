import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sqlite_g3/resources/app_color.dart';
import 'package:sqlite_g3/resources/app_icon.dart';
import 'package:sqlite_g3/resources/app_text_style.dart';
import 'package:sqlite_g3/ui_model/app_bar_action.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CommonAppBar({
    super.key,
    this.title,
    this.isBackButtonVisible = false,
    required this.actions,
  });

  final String? title;
  final bool? isBackButtonVisible;
  final List<AppBarAction> actions;

  @override
  Widget build(BuildContext context) {
    return AppBar(backgroundColor: AppColor.primary,
      title: Text(title ?? '', style: AppTextStyle.whiteColorSemiBold30),
      leading: isBackButtonVisible == true
          ? Padding(
            padding: const EdgeInsets.all(8.0),
            child: SvgPicture.asset(AppIcon.backBtn,),
          )
          : null,
      actions: actions
          .map(
            (e) => IconButton(
              onPressed: e.onPressed,
              icon: SvgPicture.asset(e.icon),
            ),
          )
          .toList(),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
