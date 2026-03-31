import 'package:flutter/material.dart';
import 'package:mobilemart/favourite.dart';
import 'package:mobilemart/profilescreen.dart';
import 'package:mobilemart/orders.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentindex = 0;

  

  TextEditingController searchController = TextEditingController();

  // favourites
List<String> favouriteItems = [];

//  cart items
List<String> cartItems = [];

void toggleFavorite(String productName) {
  setState(() {
    if (favouriteItems.contains(productName)) {
      favouriteItems.remove(productName);
    } else {
      favouriteItems.add(productName);

      // Move to Favourite Tab
      currentindex = 2;
    }
  });
}

// toggle cart
void toggleCart(String productName) {
  setState(() {
    if (cartItems.contains(productName)) {
      cartItems.remove(productName);
    } else {
      cartItems.add(productName);
    }
  });
}

  //  store favourites
  // List<String> favouriteItems = [];

  // selected category
  String selectedCategory = "all";

  //  CATEGORIES
  final List<Map<String, dynamic>> categories = [
    {"icon": Icons.phone_android, "name": "Phones", "type": "phone"},
    {"icon": Icons.laptop, "name": "Laptops", "type": "laptop"},
    {"icon": Icons.tablet, "name": "Ipads", "type": "tablet"},
    {"icon": Icons.watch, "name": "Watches", "type": "watch"},
    {"icon": Icons.camera_alt, "name": "Cameras", "type": "camera"},
    {"icon": Icons.headphones, "name": "Headphones", "type": "headphone"},
    {"icon": Icons.tv, "name": "Television", "type": "tv"},
    {"icon": Icons.add, "name": "All", "type": "all"},
  ];

  //  PRODUCTS
  final List<Map<String, String>> products = [
    {
      "name": "iPhone 13",
      "price": "\$120000",
      "old": "\$128000",
      "image": "assets/images/iphoneU13.webp",
      "type": "phone",
    },
    {
      "name": "iPhone 11",
      "price": "\$90000",
      "old": "\$95000",
      "image": "assets/images/iphone11.webp",
      "type": "phone",
    },
    {
      "name": "iPhone 12 Pro",
      "price": "\$130000",
      "old": "\$138000",
      "image": "assets/images/iphone12proU.webp",
      "type": "phone",
    },
    {
      "name": "Samsung S21",
      "price": "\$42000",
      "old": "\$50000",
      "image": "assets/images/samsung.webp",
      "type": "phone",
    },
  ];

  List<Map<String, String>> filteredProducts = [];

  @override
  void initState() {
    super.initState();
    filteredProducts = products;
  }

  // SEARCH
  void searchProducts(String query) {
    applyFilters(query: query, category: selectedCategory);
  }

  //  CATEGORY FILTER
  void filterByCategory(String type) {
    setState(() {
      selectedCategory = type;
    });

    applyFilters(query: searchController.text, category: type);
  }

  //  COMBINED FILTER
  void applyFilters({String query = "", String category = "all"}) {
    List<Map<String, String>> results = products;

    if (query.isNotEmpty) {
      results = results.where((product) {
        return product["name"]!
            .toLowerCase()
            .contains(query.toLowerCase());
      }).toList();
    }

    if (category != "all") {
      results = results.where((product) {
        return product["type"] == category;
      }).toList();
    }

    setState(() {
      filteredProducts = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F6FA),

      

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Icon(Icons.menu, color: Colors.black),
        title: Text(
          "MobileMart",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_cart, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),

      body: IndexedStack(
        index: currentindex,
        children: [
          _homeUI(),
          OrdersScreen(),
          FavouriteScreen(),
          ProfileScreen(),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentindex,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            currentindex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: "Orders"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorite"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),

      floatingActionButton: FloatingActionButton(
  backgroundColor: Colors.orange,
  onPressed: () {
    setState(() {
      currentindex = 1; // 👉 Move to Cart Tab
    });
  },
  child: Icon(Icons.shopping_cart, color: Colors.white),
),

floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,



    );
  }

  //  HOME UI
  Widget _homeUI() {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [

        // 🔍 SEARCH
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            children: [
              Icon(Icons.search, color: Colors.grey),
              SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: searchController,
                  onChanged: searchProducts,
                  decoration: InputDecoration(
                    hintText: "Search products...",
                    border: InputBorder.none,
                  ),
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 18),

        // BANNERS
        SizedBox(
          height: 160,
          child: PageView(
            children: [
              _buildBanner("Big Sale! Up to 50% Off", "assets/images/iphonesoffer.webp"),
              _buildBanner("New Arrivals", "assets/images/airpod.webp"),
              _buildBanner("Best Mobile Deals", "assets/images/mobiles.webp"),
            ],
          ),
        ),

        SizedBox(height: 20),

        //  CATEGORIES
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Categories", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            TextButton(onPressed: () {}, child: Text("See All")),
          ],
        ),

        SizedBox(height: 12),

        SizedBox(
          height: 90,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              final isSelected = selectedCategory == category["type"];

              return GestureDetector(
                onTap: () => filterByCategory(category["type"]),
                child: Container(
                  width: 80,
                  margin: EdgeInsets.only(right: 12),
                  child: Column(
                    children: [
                      Container(
                        height: 55,
                        width: 55,
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.orange : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(
                          category["icon"],
                          color: isSelected ? Colors.white : Colors.orange,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        category["name"],
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),

        SizedBox(height: 20),

        //  PRODUCTS
        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: filteredProducts.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.7,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            return _buildProductCard(filteredProducts[index]);
          },
        ),
      ],
    );
  }

  // BANNER
  Widget _buildBanner(String text, String imagePath) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
            colors: [Colors.black.withOpacity(0.5), Colors.transparent],
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
          ),
        ),
        child: Align(
          alignment: Alignment.bottomLeft,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              text,
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProductCard(Map<String, String> product) {
  bool isFav = favouriteItems.contains(product["name"]);
  bool isCart = cartItems.contains(product["name"]);

  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Stack(
      children: [

        // PRODUCT DETAILS
        Column(
          children: [
            SizedBox(height: 10),

            Image.asset(product["image"]!, height: 120),

            SizedBox(height: 10),

            Text(
              product["name"]!,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            Text(
              product["price"]!,
              style: TextStyle(color: Colors.orange),
            ),
          ],
        ),

        //  FAVORITE ICON
        Positioned(
          top: 8,
          right: 8,
          child: GestureDetector(
            onTap: () => toggleFavorite(product["name"]!),
            child: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? Colors.red : Colors.grey,
            ),
          ),
        ),

        //  CART ICON
        Positioned(
          bottom: 8,
          right: 8,
          child: GestureDetector(
            onTap: () => toggleCart(product["name"]!),
            child: Container(
              padding: EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: isCart ? Colors.orange : Colors.grey[300],
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.shopping_cart,
                size: 18,
                color: isCart ? Colors.white : Colors.black,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
}