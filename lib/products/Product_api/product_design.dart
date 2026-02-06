import 'package:api_flutter/products/Product_api/Productmodel.dart';
import 'package:api_flutter/products/Product_api/item_design.dart';
import 'package:api_flutter/products/Product_api/product_services.dart';
import 'package:api_flutter/utils/colors.dart';
import 'package:flutter/material.dart';

class ProductDesign extends StatefulWidget {
  const ProductDesign({super.key});

  @override
  State<ProductDesign> createState() => _ProductDesignState();
}

class _ProductDesignState extends State<ProductDesign> {
  List<String> categ = [
    "All",
    "Beauty",
    "Fragrancies",
    "Furniture",
    "Groceries",
  ];
  List<Product> products = [];

  void getdatatolist() async {
    try {
      final data = await ApiProductServices().fetchProduct(context);

      setState(() {
        products = data;
      });
    } catch (err) {
      print(err);
    }
  }

  int categorySelect = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getdatatolist();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0x4AFF33FB),
      appBar: AppBar(
        actions: [Icon(Icons.shopping_cart_outlined)],
        leading: Icon(Icons.search),
        title: Container(
          child: TextFormField(
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: EdgeInsets.all(10),
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                image: DecorationImage(
                  image: NetworkImage(
                    "https://imgs.search.brave.com/CrK_mJTXVPiTrpF-ApMRrZhuAN3glBzHG1TsF0b0cX8/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9zdGF0/aWMudmVjdGVlenku/Y29tL3N5c3RlbS9y/ZXNvdXJjZXMvdGh1/bWJuYWlscy8wMzcv/MDM4LzU2Ny9zbWFs/bC9haS1nZW5lcmF0/ZWQtYmFzZWQtbW9k/ZWwtbWFrZXVwLWFy/dGlzdC1vZi10aGUt/b20tZnJlZS1waG90/by5qcGVn",
                  ),
                  fit: BoxFit.fitWidth,

                  alignment: Alignment.topCenter,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(15),
                    child: SizedBox(
                      width: 300,
                      child: Text(
                        "New arrivals, find your perfect look Discover our latest collection of beauty essentials",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Padding(
            //   padding: const EdgeInsets.all(8.0),
            //   child: SingleChildScrollView(
            //     scrollDirection: Axis.horizontal,
            //     child: Row(
            //       mainAxisAlignment: MainAxisAlignment.start,
            //       children: [
            //         Container(
            //           //height: 10,
            //           decoration: BoxDecoration(
            //             color: Colors.white,
            //             border: Border.all(),
            //             borderRadius: BorderRadius.circular(20),
            //           ),
            //           child: Padding(
            //             padding: const EdgeInsets.all(8.0),
            //             child: Text("  All  "),
            //           ),
            //         ),
            //         SizedBox(width: 5),
            //         Container(
            //           //height: 10,
            //           decoration: BoxDecoration(
            //             color: Colors.white,
            //             border: Border.all(),
            //             borderRadius: BorderRadius.circular(20),
            //           ),
            //           child: Padding(
            //             padding: const EdgeInsets.all(8.0),
            //             child: Text("Beauty"),
            //           ),
            //         ),
            //         SizedBox(width: 5),
            //         Container(
            //           //height: 10,
            //           decoration: BoxDecoration(
            //             color: Colors.white,
            //             border: Border.all(),
            //             borderRadius: BorderRadius.circular(20),
            //           ),
            //           child: Padding(
            //             padding: const EdgeInsets.all(8.0),
            //             child: Text("fragrances"),
            //           ),
            //         ),
            //         SizedBox(width: 5),

            //         Container(
            //           //height: 10,
            //           decoration: BoxDecoration(
            //             color: Colors.white,
            //             border: Border.all(),
            //             borderRadius: BorderRadius.circular(20),
            //           ),
            //           child: Padding(
            //             padding: const EdgeInsets.all(8.0),
            //             child: Text("furnitures"),
            //           ),
            //         ),
            //         SizedBox(width: 5),
            //         Container(
            //           //height: 10,
            //           decoration: BoxDecoration(
            //             color: Colors.white,
            //             border: Border.all(),
            //             borderRadius: BorderRadius.circular(20),
            //           ),
            //           child: Padding(
            //             padding: const EdgeInsets.all(8.0),
            //             child: Text("groceries"),
            //           ),
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(categ.length, (index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        categorySelect = index;
                      });
                    },
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      margin: EdgeInsets.symmetric(horizontal: 3),
                      //height: 10,
                      decoration: BoxDecoration(
                        color: categorySelect == index
                            ? Colors.deepPurpleAccent
                            : Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey[600]!,
                            blurRadius: 1.2,
                            offset: Offset(0, 0.3),
                          ),
                        ],

                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8.0,
                          vertical: 5,
                        ),
                        child: Text(
                          categ[index],
                          style: TextStyle(
                            color: categorySelect == index
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 5,
                  mainAxisSpacing: 5,
                  mainAxisExtent: 250,
                ),
                itemCount: products.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final indProduct = products[index];
                  final discountPrice =
                      indProduct.price! -
                      ((indProduct.price ?? 0) *
                              indProduct.discountPercentage!) /
                          100;

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ItemDesign(
                            aProduct: indProduct,
                            discountPrice: discountPrice,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      height: 800,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.white,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 120,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: NetworkImage(
                                    indProduct.thumbnail.toString(),
                                  ),
                                ),
                              ),
                            ),
                            Text(
                              indProduct.title ?? 'N/A',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  indProduct.category ?? 'N/A',
                                  style: TextStyle(color: Colors.grey[400]),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Text(
                                  "\$${discountPrice.toStringAsFixed(2)}",
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: purpleColor,
                                  ),
                                ),
                                SizedBox(width: 10),
                                Text(
                                  "\$${indProduct.price}",
                                  style: TextStyle(
                                    decoration: TextDecoration.lineThrough,
                                    decorationColor: Colors.red,
                                    color: Colors.red,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: List.generate(5, (index) {
                                final rating = indProduct.rating ?? 0;

                                IconData icon;
                                if (rating >= index + 1) {
                                  icon = Icons.star; // full
                                } else if (rating > index &&
                                    rating < index + 1) {
                                  icon = Icons.star_half; // half
                                } else {
                                  icon = Icons.star_outline; // empty
                                }

                                return Icon(
                                  icon,
                                  size: 15,
                                  color: Colors.yellow[800],
                                );
                              }),
                            ),

                            Text(
                              indProduct.stock! < 10 ? 'LOW STOCK' : 'IN STOCK',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: indProduct.stock! < 10
                                    ? Colors.deepOrangeAccent
                                    : Colors.green,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
