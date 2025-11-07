import 'package:flutter/material.dart';

class InventoryPage extends StatefulWidget {
  const InventoryPage({super.key});

  @override
  State<InventoryPage> createState() => _InventoryPageState();
}

class _InventoryPageState extends State<InventoryPage> {
  // Dummy inventory data (later connect with backend)
  List<Map<String, dynamic>> inventory = [
    {"item": "Eggs", "quantity": 120, "price": 5.0},
    {"item": "Chicken", "quantity": 40, "price": 200.0},
  ];

  final TextEditingController _itemController = TextEditingController();
  final TextEditingController _qtyController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  /// Add Item
  void _addItem() {
    if (_itemController.text.isNotEmpty &&
        _qtyController.text.isNotEmpty &&
        _priceController.text.isNotEmpty) {
      setState(() {
        inventory.add({
          "item": _itemController.text,
          "quantity": int.parse(_qtyController.text),
          "price": double.parse(_priceController.text),
        });
      });
      _clearControllers();
      Navigator.pop(context);
    }
  }

  /// Edit Item
  void _editItem(int index) {
    final item = inventory[index];
    _itemController.text = item["item"];
    _qtyController.text = item["quantity"].toString();
    _priceController.text = item["price"].toString();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text("Edit Item", style: TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: _itemController, decoration: const InputDecoration(labelText: "Item Name")),
            TextField(controller: _qtyController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "Quantity")),
            TextField(controller: _priceController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "Price per Unit")),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            onPressed: () {
              setState(() {
                inventory[index] = {
                  "item": _itemController.text,
                  "quantity": int.parse(_qtyController.text),
                  "price": double.parse(_priceController.text),
                };
              });
              _clearControllers();
              Navigator.pop(context);
            },
            child: const Text("Update"),
          ),
        ],
      ),
    );
  }

  /// Delete Item
  void _deleteItem(int index) {
    setState(() {
      inventory.removeAt(index);
    });
  }

  /// Dialog for adding new item
  void _showAddItemDialog() {
    _clearControllers();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text("Add New Item", style: TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: _itemController, decoration: const InputDecoration(labelText: "Item Name")),
            TextField(controller: _qtyController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "Quantity")),
            TextField(controller: _priceController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "Price per Unit")),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            onPressed: _addItem,
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  void _clearControllers() {
    _itemController.clear();
    _qtyController.clear();
    _priceController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Manage Inventory", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.green,
      ),
      body: inventory.isEmpty
          ? const Center(child: Text("No items in inventory", style: TextStyle(fontSize: 16)))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: inventory.length,
              itemBuilder: (context, index) {
                final item = inventory[index];
                return Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    leading: const Icon(Icons.store, color: Colors.green, size: 30),
                    title: Text("${item["item"]} (Qty: ${item["quantity"]})",
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    subtitle: Text("Price: ₹${item["price"]}", style: const TextStyle(fontSize: 14)),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _editItem(index),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteItem(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddItemDialog,
        backgroundColor: Colors.green,
        child: const Icon(Icons.add),
      ),
    );
  }
}

