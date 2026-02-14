import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../sqlflite/add_qoutt.dart';
import '../sqlflite/model.dart';
import '../sqlflite/sqlfilte_package.dart';
import 'fav_screen.dart' show FavScreen, FavoritesScreen;


class QouttHome extends StatefulWidget {
  const QouttHome({super.key});

  @override
  State<QouttHome> createState() => _QouttHomeState();
}

class _QouttHomeState extends State<QouttHome> {
  String formatDate(String date) {
    try {
      final parsed = DateTime.parse(date);
      return DateFormat('dd MMM yyyy - hh:mm a').format(parsed);
    } catch (e) {
      return date;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'QqquoteThis',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 25),
        ),
        actions: const [
          Icon(Icons.search, size: 28, color: Colors.black),
          SizedBox(width: 16)
        ],
      ),
      body: Stack(
        children: [
          FutureBuilder<List<Quote>>(
            future: DatabaseHelper().getQuotes(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(child: Text("Error: ${snapshot.error}"));
              }
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(child: Text("No Quotes Yet"));
              }

              final data = snapshot.data!;
              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 120),
                itemCount: data.length,
                itemBuilder: (context, index) {
                  final quote = data[index];

                  return Dismissible(
                    key: Key(quote.id.toString()),
                    direction: DismissDirection.endToStart,
                    onDismissed: (direction) async {
                      await DatabaseHelper().deleteQuote(quote.id!);
                    },
                    background: Container(
                      decoration: BoxDecoration(
                        color: Colors.red.shade300,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      margin: const EdgeInsets.only(bottom: 20),
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 20),
                      child: const Icon(Icons.delete, color: Colors.white),
                    ),
                    child: IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            width: 5,
                            margin: const EdgeInsets.only(right: 12, bottom: 20),
                            decoration: BoxDecoration(
                              color: quote.isFavorite ? Colors.amber : Colors.green.shade200,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 20),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          quote.title,
                                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      IconButton(
                                        onPressed: () async {
                                          int newStatus = quote.isFavorite ? 0 : 1;
                                          await DatabaseHelper().toggleFavorite(quote.id!, newStatus as int);
                                          setState(() {});
                                        },
                                        icon: Icon(
                                          quote.isFavorite ? Icons.star : Icons.star_border,
                                          color: quote.isFavorite ? Colors.amber : Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    '"${quote.text}"',
                                    style: const TextStyle(fontSize: 15, color: Colors.black87),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    "- ${quote.author}",
                                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.grey),
                                  ),
                                  const SizedBox(height: 10),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: Text(
                                      formatDate(quote.dateTime),
                                      style: const TextStyle(fontSize: 11, color: Colors.grey),
                                    ),
                                  ),
                                ],
                              ),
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
          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                height: 60,
                width: 220,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // الزرار ده دلوقتي هيفتح صفحة المفضلات
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const FavoritesScreen ()),
                        ).then((value) => setState(() {}));
                      },
                      icon: const Icon(Icons.star, color: Colors.amber),
                    ),
                    IconButton(
                      onPressed: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const AddQuoteScreen()),
                        );
                        setState(() {});
                      },
                      icon: const Icon(Icons.add, color: Colors.white, size: 30),
                    ),
                    const Icon(Icons.grid_view, color: Colors.grey),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}