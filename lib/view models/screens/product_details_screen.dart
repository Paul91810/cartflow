import 'package:cartflow/core/constants/app_size.dart';
import 'package:cartflow/core/utils/navigation_helper.dart';
import 'package:cartflow/core/utils/snack_bar.dart';
import 'package:cartflow/widgets/custom_app_bar.dart';
import 'package:cartflow/widgets/custom_elvated_button.dart';
import 'package:cartflow/widgets/star_rating.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cartflow/data/models/home_model.dart';
import 'package:cartflow/view%20models/providers/cart_view_model.dart';
import 'package:cartflow/view%20models/screens/cart_screen.dart';

class ProductDetailPage extends StatelessWidget {
  final ProductModel product;
  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 600;

    return Scaffold(
      appBar: CustomAppBar(
        title: product.title,
        onCartPressed: () {
          Navigator.push(
            context,
            animatedRoute(
              const CartPage(),
              animationType: RouteAnimation.scale,
            ),
          );
        },
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isTablet ? 24 : 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Hero(
                tag: "product_${product.id}",
                child: Image.network(
                  product.image,
                  height: isTablet ? 400 : 250,
                ),
              ),
            ),
            AppSizes.appHeight20(context),
            Text(
              product.title,
              style: TextStyle(
                fontSize: isTablet ? 28 : 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "\$${product.price}",
              style: TextStyle(
                fontSize: isTablet ? 24 : 20,
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
            AppSizes.appHeight10(context),
            StarRating(
              rating: product.rating.rate,
              reviewCount: product.rating.count,
            ),
            AppSizes.appHeight20(context),
            Text(
              product.description,
              style: TextStyle(fontSize: isTablet ? 18 : 16),
            ),
            AppSizes.appHeight20(context),
            Consumer<CartViewModel>(
              builder: (context, cartVM, _) {
                final inCart = cartVM.isInCart(product.id);
                return SizedBox(
                  width: double.infinity,
                  child: CustomAppElevatedButton(
                    buttonSize: Size.fromHeight(isTablet ? 60 : 50),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: Text(
                        inCart ? "Already in Cart" : "Add to Cart",
                        key: ValueKey(inCart),
                        style: TextStyle(fontSize: isTablet ? 18 : 16),
                      ),
                    ),
                    onPressed: () {
                      if (inCart) {
                        Navigator.push(
                          context,
                          animatedRoute(
                            const CartPage(),
                            animationType: RouteAnimation.scale,
                          ),
                        );
                      } else {
                        cartVM.addToCart(product);

                        SnackbarHelper.showResponse(
                          backgroundColor: Colors.green,
                          context,
                          "${product.title} added to cart",
                        );
                      }
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
