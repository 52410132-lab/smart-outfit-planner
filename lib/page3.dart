import 'package:flutter/material.dart';

class Page3 extends StatelessWidget {
  final List<String> categories;
  final String occasion;
  final String style;

  const Page3({
    super.key,
    required this.categories,
    required this.occasion,
    required this.style,
  });

  Map<String, String> generateOutfit() {
    Map<String, String> clothes = {};

    if (style == 'Casual') {
      clothes = {
        'Tops': 'Casual Top',
        'Pants': 'Blue Jeans',
        'Dresses': 'Casual Dress',
        'Shoes': 'Ballet Flats',
        'Accessories': 'Casual Bag',
      };
    } else if (style == 'Formal') {
      clothes = {
        'Tops': 'Elegant Satin Shirt',
        'Pants': 'Black Trousers',
        'Dresses': 'Elegant Black Dress',
        'Shoes': 'Formal Shoes',
        'Accessories': 'Formal Accessories',
      };
    } else {
      clothes = {
        'Tops': 'Sport Top',
        'Pants': 'Beige Joggers',
        'Dresses': 'Sporty Polo Dress',
        'Shoes': 'Sport Sneakers',
        'Accessories': 'Sport Bag',
      };
    }

    return clothes;
  }

  String getImage(String category) {
    if (style == 'Formal') {
      if (category == 'Tops') {
        return 'assets/images/formal_top.jpg';
      } else if (category == 'Pants') {
        return 'assets/images/formal_pants.jpg';
      } else if (category == 'Dresses') {
        return 'assets/images/formal_dress.jpg';
      } else if (category == 'Shoes') {
        return 'assets/images/formal_shoes.webp';
      } else {
        return 'assets/images/formal_accessories.webp';
      }
    } else if (style == 'Casual') {
      if (category == 'Tops') {
        return 'assets/images/tops.jpg';
      } else if (category == 'Pants') {
        return 'assets/images/pants.webp';
      } else if (category == 'Dresses') {
        return 'assets/images/dresses.jpg';
      } else if (category == 'Shoes') {
        return 'assets/images/casual_shoes.webp';
      } else {
        return 'assets/images/accessories.jpg';
      }
    } else {
      if (category == 'Tops') {
        return 'assets/images/sport_top.jpg';
      } else if (category == 'Pants') {
        return 'assets/images/sporty_pants.jpg';
      } else if (category == 'Dresses') {
        return 'assets/images/sporty_dress.webp';
      } else if (category == 'Shoes') {
        return 'assets/images/shoes.jpg';
      } else {
        return 'assets/images/sporty_accessories.jpg';
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    Map<String, String> outfit = generateOutfit();

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'SMART OUTFIT PLANNER',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const Icon(
              Icons.checkroom,
              size: 65,
              color: Colors.black,
            ),

            const SizedBox(height: 15),

            const Text(
              'Your Perfect Outfit',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Here's your personalized look",
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 25),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: const Color(0xFFF2E5E1),
                borderRadius: BorderRadius.circular(20),
              ),

              child: Row(
                children: [
                  const Icon(
                    Icons.auto_awesome,
                    color: Colors.black,
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: Text(
                      '$style Style',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Display clothing items in a grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),

              itemCount: categories.length,

              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                mainAxisExtent: 250,
              ),

              itemBuilder: (context, index) {
                String category = categories[index];

                return Container(
                  padding: const EdgeInsets.all(10),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),

                    border: Border.all(
                      color: const Color(0xFFE5E5E5),
                    ),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),

                  child: Column(
                    children: [

                      Expanded(
                        child: Container(
                          width: double.infinity,

                          decoration: BoxDecoration(
                            color: const Color(0xFFF8F5F3),
                            borderRadius: BorderRadius.circular(15),
                          ),

                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),

                            child: Image.asset(
                              getImage(category),
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        outfit[category] ?? '',
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,

                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        category,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            const SizedBox(height: 30),

            // Occasion and style information
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: const Color(0xFFF8F2EF),
                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                children: [

                  Row(
                    children: [
                      const Icon(Icons.calendar_today_outlined),

                      const SizedBox(width: 12),

                      const Text(
                        'Occasion:',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: Text(
                          occasion,
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  Row(
                    children: [
                      const Icon(Icons.checkroom),

                      const SizedBox(width: 12),

                      const Text(
                        'Style:',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: Text(
                          style,
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Try Again button
            SizedBox(
              width: double.infinity,

              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  elevation: 0,

                  padding: const EdgeInsets.symmetric(
                    vertical: 18,
                  ),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),

                onPressed: () {
                  Navigator.pop(context);
                },

                icon: const Icon(Icons.refresh),

                label: const Text(
                  'Try Again',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // Back to Home button
            TextButton.icon(
              onPressed: () {
                Navigator.popUntil(
                  context,
                  (route) => route.isFirst,
                );
              },

              icon: const Icon(
                Icons.home_outlined,
                color: Colors.black,
              ),

              label: const Text(
                'Back to Home',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
            ),

            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}