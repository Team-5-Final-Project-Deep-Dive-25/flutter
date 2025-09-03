import 'package:ecommerce/core/assets/styles/app_text_style.dart';
import 'package:ecommerce/feature/home/data/get_all_products.dart';
import 'package:ecommerce/feature/home/data/state_product.dart';
import 'package:ecommerce/feature/home/ui/widgets/sale_list_view_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SaleListView extends StatefulWidget {
  const SaleListView({super.key});


  @override
  State<SaleListView> createState() => _SaleListViewState();
}

class _SaleListViewState extends State<SaleListView> {
  bool showViewAll = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<GetAllProducts>(context, listen: false).fetchProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<GetAllProducts>(
      builder: (context, apiService, child) {
        final provider = Provider.of<GetAllProducts>(context);

        if (provider is StateProductLoading) {
            apiService.fetchProducts();
          return Center(child: CircularProgressIndicator());
        } else if (provider is StateProductError) {
          return Center(
            child: Text(
              'Error: ${(provider as StateProductError).message}',
            ),
          );
        } else if (provider is StateProductLoaded) {

          final products = (provider as StateProductLoaded).products;
          return Column(
            children: [
              ListTile(
                title: Text('Sale', style: AppTextStyle.title),
                subtitle: Text(
                  'Super summer sale',
                  style: AppTextStyle.subtitle,
                ),
                trailing: TextButton(
                  onPressed: () {
                    setState(() {
                      showViewAll = !showViewAll;
                    });
                  },
                  child: Text('View all'),
                ),
              ),
              SizedBox(height: 10),
              showViewAll == false
                  ? SizedBox(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: products.length ,
                        itemBuilder: (context, index) {
                          return SaleListViewItem(
                            imageUrl: products[index].images!.first,
                            count: "20",
                          );
                        },
                      ),
                    )
                  : SizedBox(
                      height: 400,
                      child: GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.8,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          return SaleListViewItem(
                            imageUrl: products[index].images!.first,
                            count: "New",
                          );
                        },
                      ),
                    ),
            ],
          );
        }
        // Always return a widget if none of the above conditions are met
        return SizedBox.shrink();
      },
    );
  }
}
