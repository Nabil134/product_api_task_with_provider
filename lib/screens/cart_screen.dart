import 'package:flutter/material.dart';
import 'package:product_api_task/providers/cart_provider.dart';
import 'package:product_api_task/widgets/cart_action_btn.dart';
import 'package:product_api_task/widgets/rounded_container.dart';
import 'package:provider/provider.dart';

import '../utils/app_colors.dart';
import '../utils/app_string.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider= context.watch<CartProvider>();

    return Scaffold(
      /*bottomNavigationBar start here*/
      bottomNavigationBar:cartProvider.cartItems.isEmpty?null: Container(
          height: 75,
          color: AppColors.primaryColor,
          child: Center(
            child: Text(AppString.checkOut,style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w500,
              color: AppColors.whiteColor,
            ),),
          ),
        ),
      /*bottomNavigationBar end here*/
      appBar: AppBar(
        title: Text(AppString.cart,style: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: AppColors.blackColor,
        ),),
        centerTitle: true,
      ),
      body: cartProvider.cartItems.isEmpty?Center(child: Text(AppString.yourCartIsEmpty,style: TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w600,
        color: AppColors.blackColor,
      ),),):Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(children: [
Expanded(
  child:   ListView.separated(
    shrinkWrap: true,

      itemBuilder:(context, index) {

      final item= cartProvider.cartItems[index];

    return Container(

      padding: EdgeInsets.all(12),

      margin: EdgeInsets.only(bottom: 8),

      decoration: BoxDecoration(

          color: Color(0xFFDEDEDE),

          borderRadius: BorderRadius.circular(10),

      ),

      child: Row(
        children:[
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(item.image,height: 100,
            width: 100,
            fit: BoxFit.cover,
          ),
        ),
          SizedBox(width: 12,),
          Expanded(child: Column(
            crossAxisAlignment:CrossAxisAlignment.start,
            children: [
            Text(item.title,style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.blackColor,
            ),
            ),
              const SizedBox(height: 10,),
            Text(item.category,style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.blackColor,
            ),
            ),
              const SizedBox(height: 10,),

              Text("\$${item.price} (-\$4.00 Tax)",style: TextStyle(

                fontSize: 11,

                fontWeight: FontWeight.w400,

                color: AppColors.greyColor,

              ),

              ),

              const SizedBox(height: 10,),

              Row(

                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [

                  Row(children: [

                    CartActionButton(icon: Icons.keyboard_arrow_down, onTap: () {

                      cartProvider.decreaseQuantity(item.id);

                    },),

                    Padding(

                      padding: const EdgeInsets.symmetric(horizontal: 2),

                      child: Text("${item.qty}",style: TextStyle(

                        fontSize: 11,

                        fontWeight: FontWeight.w400,

                        color: AppColors.blackColor,

                      ),

                      ),

                    ),

                    CartActionButton(icon: Icons.keyboard_arrow_up, onTap: () {

  cartProvider.increaseQuantity(item.id);

                    },),

                  ],),

                  CartActionButton(icon: Icons.delete, onTap: () {

  cartProvider.removeFromCart(item.id);

                  },),

                ],

              ),

          ],),),

      ],

      ),

    );

  }, separatorBuilder: (context, index) => SizedBox(height: 10,), itemCount: cartProvider.cartItems.length),
),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
            Text(AppString.subTotal,style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w400,
              color: AppColors.blackColor,
            ),
            ),
            Text("\$${cartProvider.subTotal.toStringAsFixed(2)}",style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: AppColors.blackColor,
            ),
            ),
          ],),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(AppString.deliveryCharges,style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color: AppColors.blackColor,
              ),
              ),
              Text("\$${cartProvider.deliveryCharges.toStringAsFixed(2)}",style: TextStyle(
                fontWeight: FontWeight.w500,
                color: AppColors.blackColor,
              ),
              ),
            ],),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(AppString.total,style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color: AppColors.blackColor,
              ),
              ),
              Text("\$${cartProvider.total.toStringAsFixed(2)}",style: TextStyle(
                fontWeight: FontWeight.w500,
                color: AppColors.blackColor,
              ),
              ),
            ],),
        ],),
      ),
    );
  }
}
