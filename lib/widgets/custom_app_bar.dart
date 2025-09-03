import 'package:cartflow/widgets/theme_toggle_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cartflow/view%20models/providers/cart_view_model.dart';
import 'package:cartflow/widgets/cart_icon_badge.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback onCartPressed;

  const CustomAppBar({
    super.key,
    required this.title,
    required this.onCartPressed,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      actions: [
        ThemeToggleButton(),
        Consumer<CartViewModel>(
          builder: (context, cartVM, _) {
            return CartIconWithBadge(
              count: cartVM.cartCount,
              onPressed: onCartPressed,
            );
          },
        ),
      ],
    );
  }


  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
