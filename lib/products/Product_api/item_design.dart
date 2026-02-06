import 'package:api_flutter/products/Product_api/Productmodel.dart';
import 'package:api_flutter/utils/colors.dart';
import 'package:flutter/material.dart';

class ItemDesign extends StatefulWidget {
  Product aProduct;
  double discountPrice;
  ItemDesign({super.key, required this.aProduct, required this.discountPrice});

  @override
  State<ItemDesign> createState() => _ItemDesignState();
}

class _ItemDesignState extends State<ItemDesign> {
  int pageIndex = 0;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: ListView(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 50,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 1.5)],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.keyboard_arrow_left),
                  ),
                  Text(
                    'Product Details',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.share_outlined),
                      ),
                      IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 1.5)],
              ),
              height: 300,
              width: double.infinity,
              child: Stack(
                children: [
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: () {
                            if (pageIndex > 0) {
                              _pageController.previousPage(
                                duration: Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            }
                          },
                          icon: Icon(
                            Icons.keyboard_arrow_left_rounded,
                            color: pageIndex <= 0
                                ? Colors.grey[300]
                                : Colors.black,
                          ),
                        ),

                        Container(
                          height: 250,
                          width: 250,
                          child: PageView.builder(
                            controller: _pageController,
                            onPageChanged: (value) {
                              setState(() {
                                pageIndex = value;
                              });
                            },
                            itemCount: widget.aProduct.images.length,
                            itemBuilder: (context, index) {
                              return Image.network(
                                widget.aProduct.images[index],
                              );
                            },
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            if (pageIndex < widget.aProduct.images.length - 1) {
                              _pageController.nextPage(
                                duration: Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            }
                          },
                          icon: Icon(
                            Icons.keyboard_arrow_right_rounded,
                            color:
                                pageIndex >= widget.aProduct.images.length - 1
                                ? Colors.grey[200]
                                : Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // widget.aProduct.images.length - 1 <= 0
                  //     ? SizedBox()
                  //     :
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6.0),
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(widget.aProduct.images.length, (
                          index,
                        ) {
                          return AnimatedContainer(
                            duration: Duration(milliseconds: 500),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            height: pageIndex == index ? 10 : 5,
                            width: pageIndex == index ? 10 : 5,
                            decoration: BoxDecoration(
                              color: pageIndex == index
                                  ? Colors.deepPurpleAccent
                                  : Colors.grey,
                              shape: BoxShape.circle,
                            ),
                          );
                        }),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 1.5)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.aProduct.title ?? 'N/A',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 5),
                  Text(
                    widget.aProduct.brand ?? 'N/A',
                    style: TextStyle(fontSize: 14),
                  ),
                  SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            '\$${widget.discountPrice.toStringAsFixed(2)}' ??
                                '0',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: purpleColor,
                            ),
                          ),
                          SizedBox(width: 10),
                          Text(
                            '\$${widget.aProduct.price.toString()}' ?? '0',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                              decoration: TextDecoration.lineThrough,
                              decorationColor: Colors.red,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Row(
                            children: List.generate(5, (index) {
                              final rating = widget.aProduct.rating ?? 0;

                              IconData icon;
                              if (rating >= index + 1) {
                                icon = Icons.star; // full star
                              } else if (rating > index && rating < index + 1) {
                                icon = Icons.star_half; // half star
                              } else {
                                icon = Icons.star_outline; // empty star
                              }

                              return Icon(
                                icon,
                                size: 15,
                                color: Colors.yellow[800],
                              );
                            }),
                          ),
                          Text(
                            widget.aProduct.rating.toString(),
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 5),
                  Text(
                    '${widget.aProduct.stock} items left in stock',
                    style: TextStyle(color: Colors.green, fontSize: 20),
                  ),
                  SizedBox(height: 5),
                  Text(widget.aProduct.description.toString()),
                ],
              ),
            ),
            SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 1.5)],
              ),
              child: Column(
                children: [Text("Specifications", style: TextStyle())],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
