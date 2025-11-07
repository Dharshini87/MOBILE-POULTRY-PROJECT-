// lib/dashboards/all_dashboards.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:frontend_clean/dashboards/farmer/chat_page.dart';
import 'package:frontend_clean/screens/login_screen.dart';
import 'farmer/inventory_page.dart';
import 'farmer/orders_page.dart';
import 'farmer/earnings_page.dart';  
import 'package:google_maps_flutter/google_maps_flutter.dart';


/// ===================
/// DASHBOARD BUILDER
/// ===================
class _DashboardItem {
  final IconData icon;
  final String label;
  final Widget page;
  _DashboardItem(this.icon, this.label, this.page);
}

Widget _buildDashboard(BuildContext context, String title, List<_DashboardItem> items) {
  return Scaffold(
    appBar: AppBar(
      title: Text(title),
      backgroundColor: Colors.deepPurple,
    ),
    body: GridView.count(
      crossAxisCount: 2,
      padding: const EdgeInsets.all(16),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      children: items.map((item) {
        return GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => item.page));
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.deepPurple.shade50,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: const Offset(2, 2),
                )
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item.icon, size: 48, color: Colors.deepPurple),
                const SizedBox(height: 12),
                Text(item.label,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        );
      }).toList(),
    ),
  );
}

/// ===================
/// FARMER DASHBOARD
/// ===================

/// ====================== FARMER DASHBOARD ==========================
class FarmerDashboard extends StatelessWidget {
  const FarmerDashboard({super.key});

  Future<void> logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const LoginScreen(role: "farmer", selectedRole: "farmer"),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = FirebaseAuth.instance.currentUser;
    final uid = currentUser?.uid ?? "❌ No UID";
    final email = currentUser?.email ?? "❌ No Email";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Farmer Dashboard"),
        backgroundColor: Colors.green,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => logout(context),
          ),
        ],
      ),
      body: Column(
        children: [
          // Info Box
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              "Logged in as:\n📧 $email\n🆔 $uid",
              style: const TextStyle(fontSize: 14, color: Colors.black87),
              textAlign: TextAlign.center,
            ),
          ),

          // Dashboard Grid
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.all(16),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: [
                _buildCard(
                  "Manage Inventory",
                  Icons.store,
                  Colors.green,
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const InventoryPage(),
                    ),
                  ),
                ),
                _buildCard(
                  "View Orders",
                  Icons.shopping_cart,
                  Colors.orange,
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const FarmerOrdersPage(),
                    ),
                  ),
                ),
                _buildCard(
                  "Earnings",
                  Icons.attach_money,
                  Colors.blue,
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const FarmerEarningsPage(),
                    ),
                  ),
                ),
                _buildCard(
                  "Chat",
                  Icons.chat,
                  Colors.purple,
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ChatPage(
                        otherUserId: "dummyRetailer",
                        otherUserName: "RetailerBot",
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Reusable card
  static Widget _buildCard(
      String title, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 5,
        shadowColor: color.withOpacity(0.3),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: color.withOpacity(0.1),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 48, color: color),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


/// ===================
/// TRANSPORTER DASHBOARD
/// ===================




class TransporterDashboard extends StatelessWidget {
  const TransporterDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0277BD), // Blue
        title: const Text(
          "Transporter Dashboard",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 3,
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(18),
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: const [
          TransporterDashboardCard(
            icon: Icons.local_shipping,
            title: "Track Deliveries",
            color: Colors.blue,
            page: TrackDeliveriesPage(),
          ),
          TransporterDashboardCard(
            icon: Icons.assignment,
            title: "Assigned Orders",
            color: Colors.teal,
            page: AssignedOrdersPage(),
          ),
        ],
      ),
    );
  }
}

/// ✅ Reusable Card Widget
class TransporterDashboardCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final Widget page;

  const TransporterDashboardCard({
    super.key,
    required this.icon,
    required this.title,
    required this.color,
    required this.page,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        shadowColor: color.withOpacity(0.3),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: LinearGradient(
              colors: [color.withOpacity(0.9), color.withOpacity(0.7)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 56, color: Colors.white),
              const SizedBox(height: 14),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

///////////////////////////////////////////////////////////
/// ✅ TRACK DELIVERIES PAGE WITH GOOGLE MAPS
///////////////////////////////////////////////////////////
class TrackDeliveriesPage extends StatefulWidget {
  const TrackDeliveriesPage({super.key});

  @override
  State<TrackDeliveriesPage> createState() => _TrackDeliveriesPageState();
}

class _TrackDeliveriesPageState extends State<TrackDeliveriesPage> {
  late GoogleMapController mapController;

  final LatLng _center = const LatLng(13.0827, 80.2707); // Chennai
  final List<Map<String, dynamic>> deliveries = [
    {
      "deliveryId": "#D2001",
      "destination": "Retailer A - Chennai",
      "lat": 13.0827,
      "lng": 80.2707,
      "status": "On the way",
      "eta": "2 hrs"
    },
    {
      "deliveryId": "#D2002",
      "destination": "Retailer B - Coimbatore",
      "lat": 11.0168,
      "lng": 76.9558,
      "status": "Pending",
      "eta": "Not started"
    },
    {
      "deliveryId": "#D2003",
      "destination": "Retailer C - Madurai",
      "lat": 9.9252,
      "lng": 78.1198,
      "status": "Delivered",
      "eta": "Completed"
    },
  ];

  @override
  Widget build(BuildContext context) {
    Set<Marker> markers = deliveries.map((d) {
      return Marker(
        markerId: MarkerId(d["deliveryId"]),
        position: LatLng(d["lat"], d["lng"]),
        infoWindow: InfoWindow(title: d["destination"], snippet: d["status"]),
        icon: BitmapDescriptor.defaultMarkerWithHue(
          d["status"] == "Delivered"
              ? BitmapDescriptor.hueGreen
              : d["status"] == "On the way"
                  ? BitmapDescriptor.hueOrange
                  : BitmapDescriptor.hueRed,
        ),
      );
    }).toSet();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        title: const Text("Track Deliveries"),
      ),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: GoogleMap(
              onMapCreated: (controller) => mapController = controller,
              initialCameraPosition: CameraPosition(
                target: _center,
                zoom: 6,
              ),
              markers: markers,
            ),
          ),
          Expanded(
            flex: 1,
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: deliveries.length,
              itemBuilder: (context, index) {
                final delivery = deliveries[index];
                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: ListTile(
                    leading: const Icon(Icons.local_shipping,
                        color: Colors.blue, size: 28),
                    title: Text(
                      delivery["destination"],
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    subtitle: Text(
                        "Delivery ID: ${delivery["deliveryId"]}\nETA: ${delivery["eta"]}"),
                    trailing: Text(
                      delivery["status"],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: delivery["status"] == "On the way"
                            ? Colors.orange
                            : delivery["status"] == "Delivered"
                                ? Colors.green
                                : Colors.red,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

///////////////////////////////////////////////////////////
/// ✅ ASSIGNED ORDERS PAGE
///////////////////////////////////////////////////////////
class AssignedOrdersPage extends StatelessWidget {
  const AssignedOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = [
      {"orderId": "#O3001", "item": "Chicken 10kg", "pickup": "Farmer A"},
      {"orderId": "#O3002", "item": "Eggs 5 dozen", "pickup": "Farmer B"},
      {"orderId": "#O3003", "item": "Feed Bags x5", "pickup": "Farmer C"},
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF00897B),
        title: const Text("Assigned Orders"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.teal,
                child: Icon(Icons.assignment, color: Colors.white),
              ),
              title: Text(
                order["item"]!,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Text(
                  "Order ID: ${order["orderId"]}\nPickup: ${order["pickup"]}"),
              trailing: const Icon(Icons.arrow_forward_ios,
                  size: 16, color: Colors.black54),
            ),
          );
        },
      ),
    );
  }
}

/// ===================
/// RETAILER DASHBOARD
/// ===================

class RetailerDashboard extends StatelessWidget {
  const RetailerDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF00695C), // Dark Teal
        title: const Text(
          "Retailer Dashboard",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 3,
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(18),
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: const [
          RetailerDashboardCard(
            icon: Icons.storefront,
            title: "View Stock",
            color: Colors.green,
            page: StockPage(),
          ),
          RetailerDashboardCard(
            icon: Icons.receipt_long,
            title: "Orders",
            color: Colors.orange,
            page: RetailerOrderPage(),
          ),
        ],
      ),
    );
  }
}

/// ✅ Card Widget for Dashboard
class RetailerDashboardCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final Widget page;

  const RetailerDashboardCard({
    super.key,
    required this.icon,
    required this.title,
    required this.color,
    required this.page,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        shadowColor: color.withOpacity(0.3),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: LinearGradient(
              colors: [color.withOpacity(0.85), color.withOpacity(0.65)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 56, color: Colors.white),
              const SizedBox(height: 14),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

///////////////////////////////////////////////////////////
/// ✅ STOCK PAGE
///////////////////////////////////////////////////////////
class StockPage extends StatelessWidget {
  const StockPage({super.key});

  @override
  Widget build(BuildContext context) {
    final stock = [
      {"item": "Chicken", "qty": "50 kg", "price": "₹220/kg"},
      {"item": "Eggs", "qty": "500", "price": "₹5/egg"},
      {"item": "Feed Bags", "qty": "20", "price": "₹1200/bag"},
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),
        title: const Text("Available Stock"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: stock.length,
        itemBuilder: (context, index) {
          final item = stock[index];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: ListTile(
              leading: CircleAvatar(
                radius: 26,
                backgroundColor: Colors.green.shade100,
                child: Icon(Icons.shopping_basket,
                    color: Colors.green.shade800, size: 28),
              ),
              title: Text(
                item["item"]!,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Text("Qty: ${item["qty"]} • Price: ${item["price"]}"),
              trailing: const Icon(Icons.arrow_forward_ios,
                  size: 16, color: Colors.black54),
            ),
          );
        },
      ),
    );
  }
}

///////////////////////////////////////////////////////////
/// ✅ ORDERS PAGE
///////////////////////////////////////////////////////////
class RetailerOrderPage extends StatelessWidget {
  const RetailerOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = [
      {"orderId": "#1001", "item": "Chicken 5kg", "status": "Confirmed"},
      {"orderId": "#1002", "item": "Eggs 2 dozen", "status": "Pending"},
      {"orderId": "#1003", "item": "Feed Bag x3", "status": "Delivered"},
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF57C00),
        title: const Text("My Orders"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: ListTile(
              leading: CircleAvatar(
                radius: 26,
                backgroundColor: Colors.orange.shade100,
                child: Icon(Icons.receipt_long,
                    color: Colors.orange.shade800, size: 28),
              ),
              title: Text(
                order["item"]!,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Text("Order ID: ${order["orderId"]}"),
              trailing: Text(
                order["status"]!,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: order["status"] == "Confirmed"
                      ? Colors.green
                      : order["status"] == "Pending"
                          ? Colors.orange
                          : Colors.blue,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// ===================
/// USER DASHBOARD
/// ===================
class UserDashboard extends StatelessWidget {
  const UserDashboard({super.key});
  @override
  Widget build(BuildContext context) {
    return _buildDashboard(context, 'User Dashboard', [
      _DashboardItem(Icons.shopping_cart, 'Browse Products',
          const BrowseProductsPage()),
      _DashboardItem(Icons.location_on, 'Track Orders',
          const TrackOrdersPage()),
      _DashboardItem(Icons.chat_bubble_outline, 'Chat with Farmer',
          const ChatWithFarmerPage()),
      _DashboardItem(Icons.history, 'Purchase History',
          const PurchaseHistoryPage()),
    ]);
  }
}

/// ===================
/// PLACEHOLDER PAGE
/// ===================
class PlaceholderPage extends StatelessWidget {
  final String title;
  const PlaceholderPage({super.key, required this.title});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          AppBar(title: Text(title), backgroundColor: Colors.deepPurple),
      body: Center(
        child: Text(
          "$title page coming soon...",
          style: const TextStyle(fontSize: 18, color: Colors.grey),
        ),
      ),
    );
  }
}

/// ===================
/// BROWSE PRODUCTS PAGE (with Cart + Payment)
/// ===================
class BrowseProductsPage extends StatefulWidget {
  const BrowseProductsPage({super.key});
  @override
  State<BrowseProductsPage> createState() => _BrowseProductsPageState();
}

class _BrowseProductsPageState extends State<BrowseProductsPage> {
  final List<Map<String, dynamic>> products = [
    {"name": "Broiler Chicken", "price": 200, "icon": Icons.set_meal},
    {"name": "Country Chicken", "price": 300, "icon": Icons.egg},
    {"name": "Duck Eggs (6 pack)", "price": 120, "icon": Icons.egg_alt},
    {"name": "Quail Meat", "price": 250, "icon": Icons.restaurant},
  ];

  final Map<String, int> cart = {};

  int get totalItems => cart.values.fold(0, (a, b) => a + b);
  int get totalPrice {
    int total = 0;
    for (var item in cart.entries) {
      final product =
          products.firstWhere((p) => p["name"] == item.key);
      total += (product["price"] as int) * item.value;
    }
    return total;
  }

  void addToCart(String name) {
    setState(() => cart[name] = (cart[name] ?? 0) + 1);
  }

  void removeFromCart(String name) {
    setState(() {
      if (cart[name] != null && cart[name]! > 0) {
        cart[name] = cart[name]! - 1;
        if (cart[name] == 0) cart.remove(name);
      }
    });
  }

  void proceedToPayment() {
    if (cart.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Your cart is empty!")));
      return;
    }
    Navigator.push(context,
        MaterialPageRoute(builder: (_) => PaymentPage(total: totalPrice)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Browse Products"),
        backgroundColor: Colors.deepPurple,
        actions: [
          Stack(
            children: [
              IconButton(
                  icon: const Icon(Icons.shopping_cart),
                  onPressed: proceedToPayment),
              if (totalItems > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(12)),
                    child: Text("$totalItems",
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12)),
                  ),
                )
            ],
          )
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          final qty = cart[product["name"]] ?? 0;

          return Card(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16)),
            margin: const EdgeInsets.symmetric(vertical: 10),
            elevation: 4,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                  vertical: 12, horizontal: 16),
              leading: CircleAvatar(
                radius: 28,
                backgroundColor: Colors.deepPurple.shade100,
                child: Icon(product["icon"],
                    color: Colors.deepPurple, size: 30),
              ),
              title: Text(product["name"],
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.w600)),
              subtitle: Text("₹${product["price"]}",
                  style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87)),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (qty > 0)
                    IconButton(
                        icon: const Icon(Icons.remove_circle,
                            color: Colors.red, size: 28),
                        onPressed: () =>
                            removeFromCart(product["name"])),
                  if (qty > 0)
                    Text("$qty",
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                  IconButton(
                      icon: const Icon(Icons.add_circle,
                          color: Colors.green, size: 28),
                      onPressed: () => addToCart(product["name"])),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(16),
          margin: const EdgeInsets.only(bottom: 8), // lift above
          decoration: const BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(0, -2))
              ]),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Total: ₹$totalPrice",
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              ElevatedButton(
                onPressed: proceedToPayment,
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12))),
                child: const Text("Proceed to Payment",
                    style:
                        TextStyle(fontSize: 16, color: Colors.white)),
              )
            ],
          ),
        ),
      ),
    );
  }
}

/// ===================
/// PAYMENT PAGE
/// ===================
class PaymentPage extends StatelessWidget {
  final int total;
  const PaymentPage({super.key, required this.total});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          AppBar(title: const Text("Payment"), backgroundColor: Colors.deepPurple),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(20),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 6,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.payment,
                    size: 60, color: Colors.deepPurple),
                const SizedBox(height: 16),
                Text("Total to Pay: ₹$total",
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  icon: const Icon(Icons.check_circle, color: Colors.white),
                  label: const Text("Pay Now",
                      style:
                          TextStyle(fontSize: 18, color: Colors.white)),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text("Payment Successful!")));
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 32, vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12))),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// ===================
/// TRACK ORDERS PAGE
/// ===================
class TrackOrdersPage extends StatelessWidget {
  const TrackOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock order data
    final orders = [
      {"id": "ORD123", "status": "Pending", "date": "2025-08-25"},
      {"id": "ORD124", "status": "Shipped", "date": "2025-08-27"},
      {"id": "ORD125", "status": "Delivered", "date": "2025-08-29"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Track Orders"),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: const Icon(Icons.delivery_dining, color: Colors.green),
              title: Text("Order ID: ${order['id']}"),
              subtitle: Text(
                  "Status: ${order['status']}\nDate: ${order['date']}"),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}

/// ===================
/// PURCHASE HISTORY PAGE
/// ===================
class PurchaseHistoryPage extends StatelessWidget {
  const PurchaseHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock purchase history data
    final purchases = [
      {"item": "Chicken Feed", "amount": 500, "date": "2025-08-10"},
      {"item": "Medicine Pack", "amount": 300, "date": "2025-08-15"},
      {"item": "Vaccination Service", "amount": 700, "date": "2025-08-20"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Purchase History"),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: purchases.length,
        itemBuilder: (context, index) {
          final purchase = purchases[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: const Icon(Icons.shopping_bag, color: Colors.blue),
              
              subtitle: Text("Date: ${purchase['date']}"),
              trailing: Text(
                "₹${purchase['amount']}",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          );
        },
      ),
    );
  }
}


/// ===================
/// CHAT WITH FARMER
/// ===================
class ChatWithFarmerPage extends StatefulWidget {
  const ChatWithFarmerPage({super.key});
  @override
  State<ChatWithFarmerPage> createState() => _ChatWithFarmerPageState();
}

class _ChatWithFarmerPageState extends State<ChatWithFarmerPage> {
  final List<Map<String, String>> messages = [
    {"sender": "farmer", "text": "Hello! How can I help you today?"},
  ];
  final TextEditingController _controller = TextEditingController();

  void _sendMessage() {
    if (_controller.text.isNotEmpty) {
      setState(() =>
          messages.add({"sender": "user", "text": _controller.text}));
      Future.delayed(const Duration(seconds: 1), () {
        setState(() => messages.add(
            {"sender": "farmer", "text": "Yes, fresh broiler is available today!"}));
      });
      _controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
          backgroundColor: Colors.deepPurple,
          title: const Text("Chat with Farmer")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                bool isUser = messages[index]["sender"] == "user";
                return Align(
                  alignment: isUser
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: isUser ? Colors.deepPurple : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                            offset: const Offset(2, 2))
                      ],
                    ),
                    child: Text(messages[index]["text"]!,
                        style: TextStyle(
                            color: isUser ? Colors.white : Colors.black87,
                            fontSize: 16)),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: const BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        offset: Offset(0, -2))
                  ]),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      style: const TextStyle(fontSize: 16),
                      decoration: InputDecoration(
                          hintText: "Type a message...",
                          hintStyle: TextStyle(color: Colors.grey[500]),
                          border: InputBorder.none),
                    ),
                  ),
                  IconButton(
                      icon: const Icon(Icons.send, color: Colors.deepPurple),
                      onPressed: _sendMessage),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
