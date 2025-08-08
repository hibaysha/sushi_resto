import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sushi_resto/components/button.dart';
import 'package:sushi_resto/molels/food.dart';
import 'package:sushi_resto/molels/shop.dart';
import 'package:sushi_resto/theme/colors.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  //remove from cart
  void removeFromCart(Food food, BuildContext context) {
    //get access to the shop
    final shop = context.read<Shop>();
    //remove from cart
    shop.removeFromCart(food);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<Shop>(
      builder:
          (context, value, child) => Scaffold(
            backgroundColor: primary,
            appBar: AppBar(
              title: Text("My Cart"),
              elevation: 0,
              backgroundColor: primary,
            ),
            body: Column(
              children: [
                //cart
                Expanded(
                  child: ListView.builder(
                    itemCount: value.cart.length,
                    itemBuilder: (context, index) {
                      // get food from cart
                      final Food food = value.cart[index];
                      //get food name
                      final String foodName = food.name;
                      //get food price
                      final String foodPrice = food.price;
                      //return list tile
                      return Container(
                        decoration: BoxDecoration(
                          color: secondary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        margin: EdgeInsets.only(left: 20, right: 20, top: 20),
                        child: ListTile(
                          title: Text(
                            foodName,
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          subtitle: Text(
                            '\$$foodPrice',
                            style: TextStyle(color: Colors.grey[200]),
                          ),
                          trailing: IconButton(
                            onPressed: () => removeFromCart(food, context),
                            icon: Icon(Icons.delete, color: Colors.grey[300]),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                //pay buttton
                Padding(
                  padding: const EdgeInsets.all(25.0),
                  child: MyButton(text: "Pay Now", onTap: () {}),
                ),
              ],
            ),
          ),
    );
  }
}
