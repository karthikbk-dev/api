import 'package:api_flutter/model/quote_model.dart';
import 'package:api_flutter/model/services/api_quote_services.dart';
import 'package:api_flutter/utils/constants.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final color = AppColors();

  List<QuoteModel> quoteList = [];

  void getQoutes() async {
    final data = await ApiQuoteServices().fetchQuotes(context);

    setState(() {
      quoteList = data;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getQoutes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: color.primaryColor,
      appBar: AppBar(
        title: const Text('Rest Api'),
        backgroundColor: color.secondaryColor,
      ),
      body: ListView.builder(
        itemCount: quoteList.length,
        itemBuilder: (_, index) {
          return Container(
            margin: const EdgeInsets.all(10),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.6),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  quoteList[index].quote ?? '',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
                AppSize().sh10,
                Align(
                  alignment: Alignment.centerRight,
                  child: Text('- ${quoteList[index].author}'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
