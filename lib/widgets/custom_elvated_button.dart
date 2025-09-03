import 'package:cartflow/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class CustomAppElevatedButton extends StatelessWidget {
  const CustomAppElevatedButton({
    super.key,
    required this.child,
    required this.onPressed,
    this.backGroundcolor,
    this.disabledBackgroundColor,
    this.shape,
    this.buttonSize,
    this.bordersideColor,
    this.textStyle,
  });

  final Widget child;
  final void Function() onPressed;
  final Color? backGroundcolor;
  final Color? disabledBackgroundColor;
  final OutlinedBorder? shape;
  final Size? buttonSize;
  final Color? bordersideColor;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        side: BorderSide(
          color:
              bordersideColor ??
              (isDark ? AppColors.darkPrimary : AppColors.lightPrimary),
        ),
        disabledBackgroundColor:
            disabledBackgroundColor ??
            (isDark ? AppColors.darkCard : AppColors.lightCard),
        backgroundColor:
            backGroundcolor ??
            (isDark ? AppColors.darkButton : AppColors.lightButton),

        shape: shape,
        minimumSize: buttonSize ?? const Size(150, 48),
        textStyle: textStyle ?? Theme.of(context).textTheme.labelLarge,
      ),
      child: child,
    );
  }
}
