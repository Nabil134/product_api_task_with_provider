import 'package:flutter/material.dart';
import 'package:product_api_task/providers/nav_provider.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';
import '../providers/fav_provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_string.dart';
import '../widgets/rounded_container.dart';

class FavoriteScreen extends StatelessWidget {
  FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider= context.watch<CartProvider>();
  final navProvider= context.watch<NavProvider>();
  final favProvider= context.watch<FavProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text(AppString.favorite,style: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: AppColors.blackColor,
        ),),
        centerTitle: true,
        leading:   RoundedContainer(icon: Icons.arrow_back, onTap: () => Navigator.pop(context),) ,
        actions: [
          InkWell(
            onTap: () => navProvider.changeIndex(2),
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
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14,vertical: 14),
        child: favProvider.favItems.isEmpty?Center(
          child: Text(AppString.favIsEmpty,style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: AppColors.blackColor,
          ),),
        ):GridView.builder(
          itemCount: favProvider.favItems.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.6,
          ), itemBuilder: (context, index) {
          final item=favProvider.favItems[index];
          return  Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F6FA),
                  borderRadius: BorderRadius.circular(15),
                ),
                child:   Stack(

                  children: [

                    SizedBox(
                      height:200,
                      child: ClipRRect(

                        borderRadius: BorderRadius.circular(15),

                        child: Image.network(item.image,height: double.infinity,width: double.infinity,fit: BoxFit.cover,),

                      ),
                    ),

                    Align(
                      alignment: Alignment.topRight,
                      child: InkWell(
                        onTap: ()=>favProvider.removeFavorite(item.id),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child:Icon(Icons.favorite,color: Colors.red,),
                        ),
                      ),),

                  ],
                ),
              ),
              const SizedBox(height: 8,),
              Text(item.title,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primaryColor,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(height: 2,),
              Text("\$${item.price}",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primaryColor,
                ),
              ),
            ],
          );

        },),
      ),
    );
  }
}
