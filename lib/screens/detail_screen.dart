import 'package:flutter/material.dart';
import 'package:product_api_task/providers/product_provider.dart';
import 'package:product_api_task/screens/cart_screen.dart';
import 'package:product_api_task/utils/app_colors.dart';
import 'package:product_api_task/utils/app_string.dart';
import 'package:product_api_task/widgets/rounded_container.dart';
import 'package:provider/provider.dart';

import '../models/product_model.dart';
import '../providers/cart_provider.dart';
import '../providers/nav_provider.dart';

class DetailScreen extends StatelessWidget {
  ProductModel product;
   DetailScreen({super.key,required this.product});

  @override
  Widget build(BuildContext context) {
    final productProvider=context.watch<ProductProvider>();
    final cartProvider=context.watch<CartProvider>();
    return Scaffold(
      /*bottomNavigationBar start here*/
      bottomNavigationBar: InkWell(
        onTap: () {
          final isInCart = cartProvider.isInCart(product.id);
          cartProvider.addToCart(product);
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:
          Text(isInCart?"${product.title} Already Added To Cart":"${product.title} Successfully Added To Cart"),),);
        },
        child: Container(
          height: 75,
          color: AppColors.primaryColor,
          child: Center(
            child: Text(AppString.addToCart,style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w500,
              color: AppColors.whiteColor,
            ),),
          ),
        ),
      ),
      /*bottomNavigationBar end here*/
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        /*first portion start here*/
        Container(
          alignment: Alignment.topCenter,
          height: MediaQuery.of(context).size.height*0.5,
          decoration: BoxDecoration(
            color: Color(0xFFF5F6FA),
            image: DecorationImage(image: NetworkImage(product.image),fit: BoxFit.cover),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
           RoundedContainer(icon: Icons.arrow_back, onTap: () {
             Navigator.pop(context);
             productProvider.clearSearchController();
             },) ,
              InkWell(
                onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => CartScreen(),),),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    padding: EdgeInsets.all(10),
                    decoration: const BoxDecoration(
                      color: Color(0xFFF5F6FA),
                      shape: BoxShape.circle,
                    ),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Icon(Icons.shopping_cart_outlined),
                        if(cartProvider.cartItems.length>0)
                          Positioned(
                            top: -6,
                            right: -6,
                            child: Container(
                              padding: EdgeInsets.all(5),
                              constraints: BoxConstraints(
                                minHeight: 18,
                                minWidth: 18,
                              ),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.red,
                              ),
                              child: Center(
                                child: Text(cartProvider.cartItems.length.toString(),style: TextStyle(
                                  color:AppColors.whiteColor,fontSize: 11,fontWeight: FontWeight.bold,
                                ),),
                              ),
                            ),
                          ),
                      ],),
                  ),
                ),
              ),
          ],),
        ),
        /*first portion end here*/
        /*second portion start here*/
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14,vertical: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                Text(AppString.category,style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: AppColors.greyColor,
                ),),
                Text(AppString.price,style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: AppColors.greyColor,
                ),),
              ],),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(product.category,style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: AppColors.greyColor,
                  ),),
                  Text("\$${product.price}",style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: AppColors.greyColor,
                  ),),
                ],),
              Text(AppString.description,style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: AppColors.blackColor,
              ),),
              AnimatedSize(
                duration: const Duration(milliseconds: 300),
                child: Text(product.description,
                  maxLines: productProvider.isExpanded?null:3,
                  overflow: productProvider.isExpanded?TextOverflow.visible:TextOverflow.ellipsis,
                  style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: AppColors.greyColor,
                ),),
              ),
              const SizedBox(height: 5,),
              GestureDetector(onTap: () {
context.read<ProductProvider>().toggleDescription();
              },child: Text(productProvider.isExpanded?"Read Less":"Read More",style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.blackColor,
              ),),),
            ],
          ),
        ),
        /*second portion end here*/
      ],),
    );
  }
}
