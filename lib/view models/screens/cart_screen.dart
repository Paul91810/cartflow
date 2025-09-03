import 'package:cartflow/core/utils/navigation_helper.dart';
import 'package:cartflow/core/utils/snack_bar.dart';
import 'package:cartflow/view%20models/screens/product_details_screen.dart';
import 'package:cartflow/widgets/custom_elvated_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cartflow/view%20models/providers/cart_view_model.dart';
import 'package:cartflow/data/models/cart_item_model.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 600;

    return Consumer<CartViewModel>(
      builder: (context, cartVM, _) {
        return Scaffold(
          appBar: AppBar(title: const Text("My Cart")),
          body: cartVM.cartItems.isEmpty
              ? const Center(child: Text("Your cart is empty"))
              : Column(
                  children: [
                    Expanded(
                      child: ListView.separated(
                        itemCount: cartVM.cartItems.length,
                        separatorBuilder: (_, __) => const Divider(),
                        itemBuilder: (context, index) {
                          final CartItemModel item = cartVM.cartItems[index];

                          return InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                animatedRoute(
                                  ProductDetailPage(product: item.product),
                                  animationType: RouteAnimation.scale,
                                ),
                              );
                            },
                            child: ListTile(
                              leading: Image.network(
                                item.product.image,
                                width: isTablet ? 70 : 50,
                                height: isTablet ? 70 : 50,
                              ),
                              title: Text(
                                item.product.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontSize: isTablet ? 18 : 14),
                              ),
                              subtitle: Text(
                                "\$${item.product.price.toStringAsFixed(2)}",
                                style: TextStyle(fontSize: isTablet ? 16 : 14),
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      if (item.quantity > 1) {
                                        cartVM.removeFromCart(item.product);
                                      } else {
                                        SnackbarHelper.showResponse(
                                          context,
                                          "Minimum 1 item required",
                                          backgroundColor: Colors.red,
                                        );
                                      }
                                    },
                                    icon: const Icon(Icons.remove),
                                  ),
                                  Text(
                                    "${item.quantity}",
                                    style: TextStyle(
                                      fontSize: isTablet ? 18 : 16,
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () =>
                                        cartVM.addToCart(item.product),
                                    icon: const Icon(Icons.add),
                                  ),
                                  IconButton(
                                    onPressed: () => cartVM
                                        .removeItemCompletely(item.product),
                                    icon: const Icon(
                                      Icons.delete,
                                      color: Colors.red,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.all(isTablet ? 24 : 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Total: \$${cartVM.totalPrice.toStringAsFixed(2)}",
                            style: TextStyle(
                              fontSize: isTablet ? 20 : 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          CustomAppElevatedButton(
                            child: Text(
                              "Checkout",
                              style: TextStyle(fontSize: isTablet ? 18 : 16),
                            ),
                            onPressed: () => _checkout(context, cartVM),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
        );
      },
    );
  }

  void _checkout(BuildContext context, CartViewModel cartVM) {
    if (cartVM.cartItems.isEmpty) {
      SnackbarHelper.showResponse(
        context,
        "Your cart is empty",
        backgroundColor: Colors.red,
      );
      return;
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Confirm Checkout"),
        content: Text(
          "Total amount: \$${cartVM.totalPrice.toStringAsFixed(2)}\n\nDo you want to proceed?",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), // Cancel
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              cartVM.clearCart();
              Navigator.pop(context);
              SnackbarHelper.showResponse(
                context,
                "Checkout successful",
                backgroundColor: Colors.green,
              );
            },
            child: const Text("Confirm"),
          ),
        ],
      ),
    );
  }
}
