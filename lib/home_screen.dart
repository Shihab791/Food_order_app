import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ১. লোকেশন এবং মেনু আইকন রো (Row)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween, // ফিক্সড: between বদলে spaceBetween করা হয়েছে
                children: [
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.red, size: 30),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Current Location', style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.bold)),
                          const Text('Venice, Italy', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        ],
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.grid_view, size: 30, color: Colors.black),
                    onPressed: () {},
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // ২. টাইটেল টেক্সট
              const Text('Food', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w400, color: Color(0xFF6A4B35))),
              const Text('Delivery', style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.red)),
              const SizedBox(height: 15),

              // ৩. সার্চ বার
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search for shops & restaurants',
                  prefixIcon: const Icon(Icons.search, color: Colors.red),
                  filled: true,
                  fillColor: Colors.grey[100],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 25),

              // ৪. প্রোমোশনাল ব্যানার (Diet Coke)
              Container(
                width: double.infinity,
                height: 160,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(80), // ডিম্বাকৃতি শেপ
                ),
                child: Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 40.0, top: 35),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('14 March', style: TextStyle(color: Colors.white70, fontSize: 16)),
                          Text('Free Cold Drink', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                          Text('For All Orders Over 100\$', style: TextStyle(color: Colors.white70, fontSize: 14)),
                        ],
                      ),
                    ),
                    Positioned(
                      right: 20,
                      top: -10,
                      child: Container(
                        height: 180,
                        width: 120,
                        color: Colors.transparent,
                        child: Image.asset(
                          'assets/icons/Diet_coke.jpg', // আপনার কোডের পাথ অনুযায়ী রাখা হলো
                          height: 180,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.local_drink, size: 80, color: Colors.white);
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),

              // ৫. ক্যাটাগরি সেকশন
              buildSectionTitle('Categories'),
              const SizedBox(height: 10),
              SizedBox(
                height: 60,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    buildCategoryCard('Burger', 'assets/icons/burger.jpg'),
                    buildCategoryCard('Pizza', 'assets/icons/pizza.jpg'),
                    buildCategoryCard('Drinks', 'assets/icons/coacola.jpg'),
                  ],
                ),
              ),
              const SizedBox(height: 25),

              // ৬. টপ ব্র্যান্ড সেকশন
              buildSectionTitle('Top Brands in spotlight'),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween, // ফিক্সড: spaceBetween করা হয়েছে
                children: [
                  buildBrandItem('KFC', 'assets/icons/kfc.jpg', '35 MIN'),
                  buildBrandItem('Dominos', 'assets/icons/dominos.jpg', '35 MIN'),
                  buildBrandItem('Burger King', 'assets/icons/burger_king.jpg', '35 MIN'), // ফিক্সড: .svg ফরম্যাট বদলে .jpg করা হয়েছে
                  buildBrandItem('Mcdonalds', 'assets/icons/mcdonalds.png', '35 MIN'), // ফিক্সড: সহজ ফাইলের নাম দেওয়া হয়েছে
                ],
              ),
              const SizedBox(height: 25),

              // ৭. ডেইলি ডিলস সেকশন (নিচের অংশ)
              buildSectionTitle('You daily deals'),
              const SizedBox(height: 15),
              SizedBox(
                height: 150,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    buildDealCard('assets/icons/taitle1.png'),
                    buildDealCard('assets/icons/taitle2.png'),
                    buildDealCard('assets/icons/taitle3.png'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // সেকশন হেডার তৈরি করার মেথড
  Widget buildSectionTitle(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween, // ফিক্সড: spaceBetween করা হয়েছে
      children: [
        Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF4A4A4A))),
        TextButton(onPressed: () {}, child: const Text('VIEW ALL', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold))),
      ],
    );
  }

  // ক্যাটাগরিカード
  Widget buildCategoryCard(String name, String imagePath) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 5)],
      ),
      child: Row(
        children: [
          Image.asset(
            imagePath,
            width: 35,
            height: 35,
            errorBuilder: (context, error, stackTrace) => const Icon(Icons.fastfood, color: Colors.orange),
          ),
          const SizedBox(width: 8),
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
        ],
      ),
    );
  }

  // ব্র্যান্ড আইটেম
  Widget buildBrandItem(String name, String imagePath, String time) {
    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: Colors.grey[100],
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(
              imagePath,
              errorBuilder: (context, error, stackTrace) => const Icon(Icons.store, color: Colors.red),
            ),
          ),
        ),
        const SizedBox(height: 5),
        Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        Text(time, style: const TextStyle(color: Colors.grey, fontSize: 11)),
      ],
    );
  }

  // ডিল কার্ড
  Widget buildDealCard(String imagePath) {
    return Container(
      width: 130,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.grey[200],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Image.asset(
          imagePath,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => const Center(child: Icon(Icons.local_offer, color: Colors.grey)),
        ),
      ),
    );
  }
}