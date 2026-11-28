import 'package:flutter/material.dart';
import 'page3.dart';

class Page2 extends StatefulWidget {
  const Page2({super.key});

  @override
  State<Page2> createState() => _Page2State();
}

class _Page2State extends State<Page2> {
  List<String> categories = [
    'Tops',
    'Pants',
    'Dresses',
    'Shoes',
    'Accessories',
  ];

  Map<String, String> categoryImages = {
    'Tops': 'assets/images/tops.jpg',
    'Pants': 'assets/images/pants.webp',
    'Dresses': 'assets/images/dresses.jpg',
    'Shoes': 'assets/images/shoes.jpg',
    'Accessories': 'assets/images/accessories.jpg',
  };

  List<String> selectedCategories = [];

  String occasion = 'University';
  String style = 'Casual';

  @override
  Widget build(BuildContext context) {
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Icon(
                Icons.checkroom,
                size: 60,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 15),

            const Center(
              child: Text(
                'My Wardrobe',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),

            const SizedBox(height: 8),

            const Center(
              child: Text(
                'Choose what you have and create your perfect outfit',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey,
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'Clothing Categories',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            // Clothing categories
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              mainAxisExtent: 180,

              children: categories.map((category) {
                bool isSelected =
                    selectedCategories.contains(category);

                return InkWell(
                  onTap: () {
                    setState(() {
                      if (isSelected) {
                        selectedCategories.remove(category);
                      } else {
                        selectedCategories.add(category);
                      }
                    });
                  },

                  child: Container(
                    padding: const EdgeInsets.all(8),

                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFFF2E5E1)
                          : Colors.white,

                      borderRadius: BorderRadius.circular(18),

                      border: Border.all(
                        color: isSelected
                            ? Colors.black
                            : Colors.grey.shade300,
                        width: isSelected ? 2 : 1,
                      ),
                    ),

                    child: Column(
                      children: [
                        Expanded(
                          child: Stack(
                            children: [
                              Container(
                                width: double.infinity,
                                height: double.infinity,

                                decoration: BoxDecoration(
                                  color: const Color(0xFFF8F2EF),
                                  borderRadius:
                                      BorderRadius.circular(12),
                                ),

                                child: ClipRRect(
                                  borderRadius:
                                      BorderRadius.circular(12),

                                  child: Image.asset(
                                    categoryImages[category]!,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),

                              if (isSelected)
                                const Positioned(
                                  top: 5,
                                  right: 5,

                                  child: CircleAvatar(
                                    radius: 12,
                                    backgroundColor: Colors.black,

                                    child: Icon(
                                      Icons.check,
                                      color: Colors.white,
                                      size: 16,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          category,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,

                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 30),

            // Occasion
            const Row(
              children: [
                Icon(Icons.calendar_today_outlined),
                SizedBox(width: 10),

                Text(
                  'Select Occasion',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            Wrap(
              spacing: 10,
              runSpacing: 10,

              children: [
                'University',
                'Casual',
                'Work',
                'Party',
              ].map((item) {
                return ChoiceChip(
                  label: Text(item),
                  selected: occasion == item,

                  selectedColor: const Color(0xFFF2E5E1),
                  backgroundColor: const Color(0xFFF8F2EF),

                  labelStyle: const TextStyle(
                    color: Colors.black,
                    fontSize: 15,
                  ),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),

                  onSelected: (value) {
                    setState(() {
                      occasion = item;
                    });
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 30),

            // Style
            const Row(
              children: [
                Icon(Icons.checkroom),
                SizedBox(width: 10),

                Text(
                  'Select Style',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            Wrap(
              spacing: 10,
              runSpacing: 10,

              children: [
                'Casual',
                'Formal',
                'Sporty',
              ].map((item) {
                return ChoiceChip(
                  label: Text(item),
                  selected: style == item,

                  selectedColor: const Color(0xFFF2E5E1),
                  backgroundColor: const Color(0xFFF8F2EF),

                  labelStyle: const TextStyle(
                    color: Colors.black,
                    fontSize: 15,
                  ),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),

                  onSelected: (value) {
                    setState(() {
                      style = item;
                    });
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 35),

            // Generate Outfit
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
                  if (selectedCategories.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Please select clothing categories',
                        ),
                      ),
                    );
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Page3(
                          categories: List.of(selectedCategories),
                          occasion: occasion,
                          style: style,
                        ),
                      ),
                    );
                  }
                },

                icon: const Icon(Icons.auto_awesome),

                label: const Text(
                  'Generate Outfit',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}