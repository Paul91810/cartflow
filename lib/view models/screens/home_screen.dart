import 'package:cartflow/core/constants/app_size.dart';
import 'package:cartflow/core/utils/navigation_helper.dart';
import 'package:cartflow/core/utils/snack_bar.dart';
import 'package:cartflow/widgets/custom_app_bar.dart';
import 'package:cartflow/widgets/custom_elvated_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cartflow/view%20models/providers/cart_view_model.dart';
import 'package:cartflow/view%20models/providers/home_view_model.dart';
import 'package:cartflow/view%20models/screens/cart_screen.dart';
import 'package:cartflow/view%20models/screens/product_details_screen.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final productVM = Provider.of<ProductViewModel>(context);
    final screenWidth = MediaQuery.of(context).size.width;

    final isTablet = screenWidth > 600;
    final crossAxisCount = isTablet ? 4 : 2;

    return Scaffold(
      appBar: CustomAppBar(
        title: "ShopEase",
        onCartPressed: () {
          Navigator.push(context, animatedRoute(const CartPage()));
        },
      ),

      body: RefreshIndicator(
        onRefresh: () => productVM.loadProducts(),
        child: Builder(
          builder: (context) {
            if (productVM.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (productVM.error != null) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(productVM.error!),
                    CustomAppElevatedButton(
                      child: const Text("Retry"),
                      onPressed: () async {
                        await productVM.loadProducts();
                      },
                    ),
                  ],
                ),
              );
            }

            if (productVM.products.isEmpty) {
              return const Center(child: Text("No products found"));
            }

            return GridView.builder(
              padding: AppSizes.commonPadding(context),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                childAspectRatio: isTablet ? 0.8 : 0.75,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: productVM.products.length,
              itemBuilder: (context, index) {
                final product = productVM.products[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      animatedRoute(ProductDetailPage(product: product)),
                    );
                  },
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(12),
                            ),
                            child: Center(
                              child: Image.network(
                                product.image,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontSize: isTablet ? 18 : 14),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "\$${product.price}",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: isTablet ? 18 : 16,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Consumer<CartViewModel>(
                                builder: (context, cartVM, _) {
                                  final inCart = cartVM.isInCart(product.id);
                                  return SizedBox(
                                    width: double.infinity,
                                    child: CustomAppElevatedButton(
                                      child: AnimatedSwitcher(
                                        duration: const Duration(
                                          milliseconds: 300,
                                        ),
                                        child: Text(
                                          inCart
                                              ? "Already in Cart"
                                              : "Add to Cart",
                                          key: ValueKey(inCart),
                                          style: TextStyle(
                                            fontSize: isTablet ? 16 : 14,
                                          ),
                                        ),
                                      ),
                                      onPressed: () {
                                        if (inCart) {
                                          Navigator.push(
                                            context,
                                            animatedRoute(const CartPage()),
                                          );
                                        } else {
                                          cartVM.addToCart(product);

                                        SnackbarHelper.showResponse(
                                          backgroundColor: Colors.green,
                                          context, "${product.title} added to cart",);
                                        }
                                      },
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
