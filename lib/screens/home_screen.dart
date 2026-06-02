import 'package:flutter/material.dart';
import 'package:product_api_task/providers/fav_provider.dart';
import 'package:product_api_task/providers/product_provider.dart';
import 'package:product_api_task/screens/detail_screen.dart';
import 'package:product_api_task/utils/app_colors.dart';
import 'package:product_api_task/utils/app_string.dart';
import 'package:product_api_task/widgets/rounded_container.dart';
import 'package:provider/provider.dart';
import '../data/status.dart';
import '../providers/cart_provider.dart';
import '../providers/nav_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productProvider= context.watch<ProductProvider>();
    final cartProvider= context.watch<CartProvider>();
    final navProvider= context.watch<NavProvider>();
    final favProvider= context.watch<FavProvider>();
    return Scaffold(
      appBar: AppBar(
        leading: RoundedContainer(icon: Icons.menu,onTap: (){},),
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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14,vertical: 14),
          child: Column(children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Color(0xFFF5F6FA),
              ),
              child: TextFormField(
                controller: productProvider.searchController,
                onChanged: (value) => context.read<ProductProvider>().searchProducts(value),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: AppString.search,
                  hintStyle: TextStyle(
fontWeight: FontWeight.w400,
                    fontSize: 15,
                    color: AppColors.greyColor,
                  ),
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(Icons.search,color: AppColors.greyColor,),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20,),
            Builder(builder: (_) {
              if(productProvider.status==Status.LOADING){
                return const Center(child: CircularProgressIndicator(),);
              }
              if(productProvider.status==Status.ERROR){
                return Center(child: Text(productProvider.error),);
              }
              return GridView.builder(
                physics:const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: productProvider.filteredProducts.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.6,
              ), itemBuilder: (context, index) {
                  final item= productProvider.filteredProducts[index];
                return  InkWell(
                  onTap: () {
                    productProvider.resetToggleDescription();
                    Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(product: item),),);
                    },
                  child: Column(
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

      InkWell(
        onTap: ()=>favProvider.toggleFavorite(item),
        child: Align(
          alignment: Alignment.topRight,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child:favProvider.isFavorite(item.id)?Icon(Icons.favorite,color: Colors.red,): Icon(Icons.favorite_border,color: AppColors.whiteColor,),
          ),),
      ),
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
                      ),
                );

              },);

            },),
          ],),
        ),
      ),
    );
  }
}
