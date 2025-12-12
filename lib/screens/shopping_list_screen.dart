import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/shopping_item.dart';

class ShoppingListScreen extends StatefulWidget {
  const ShoppingListScreen({super.key});

  @override
  State<ShoppingListScreen> createState() => _ShoppingListScreenState();
}

class _ShoppingListScreenState extends State<ShoppingListScreen> {
  List<ShoppingItem> items = [];

  final Map<String, IconData> categoryIcons = {
    'Makanan': Icons.restaurant_rounded,
    'Minuman': Icons.local_drink_rounded,
    'Elektronik': Icons.devices_rounded,
    'Kosmetik': Icons.spa_rounded,
    'Fashion': Icons.checkroom_rounded,
    'Peralatan Rumah Tangga': Icons.home_rounded,
    'Buku & Alat Tulis': Icons.book_rounded,
    'Kesehatan': Icons.medical_services_rounded,
    'Otomotif': Icons.directions_car_rounded,
    'Olahraga': Icons.sports_basketball_rounded,
    'Bayi & Anak': Icons.child_care_rounded,
  };

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  Future<void> _loadItems() async {
    final prefs = await SharedPreferences.getInstance();
    String? data = prefs.getString('shopping_items');
    if (data != null) {
      List<dynamic> jsonList = jsonDecode(data);
      setState(() {
        items = jsonList.map((json) => ShoppingItem.fromJson(json)).toList();
      });
    }
  }

  Future<void> _saveItems() async {
    final prefs = await SharedPreferences.getInstance();
    List<Map<String, dynamic>> jsonList = items.map((item) => item.toJson()).toList();
    await prefs.setString('shopping_items', jsonEncode(jsonList));
  }

  void _addOrEditItemDialog({ShoppingItem? item, int? index}) {
    final nameController = TextEditingController(text: item?.name ?? '');
    final qtyController = TextEditingController(text: item?.quantity.toString() ?? '');
    String category = item?.category ?? 'Makanan';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFFFB6C1).withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                item == null ? Icons.add_shopping_cart_rounded : Icons.edit_note_rounded,
                color: const Color(0xFFFF69B4),
                size: 28,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              item == null ? 'Tambah Barang' : 'Edit Barang',
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                color: Color(0xFFFF69B4),
              ),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Nama Barang',
                  labelStyle: const TextStyle(color: Color(0xFFFF69B4)),
                  filled: true,
                  fillColor: const Color(0xFFFFF0F5),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(color: Color(0xFFFFB6C1), width: 2),
                  ),
                  prefixIcon: const Icon(Icons.shopping_basket_rounded, color: Color(0xFFFF69B4)),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: qtyController,
                decoration: InputDecoration(
                  labelText: 'Jumlah',
                  labelStyle: const TextStyle(color: Color(0xFFFF69B4)),
                  filled: true,
                  fillColor: const Color(0xFFFFF0F5),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(color: Color(0xFFFFB6C1), width: 2),
                  ),
                  prefixIcon: const Icon(Icons.add_circle_outline_rounded, color: Color(0xFFFF69B4)),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: category,
                decoration: InputDecoration(
                  labelText: 'Kategori',
                  labelStyle: const TextStyle(color: Color(0xFFFF69B4)),
                  filled: true,
                  fillColor: const Color(0xFFFFF0F5),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: const Icon(Icons.category_rounded, color: Color(0xFFFF69B4)),
                ),
                items: categoryIcons.keys.map((cat) {
                  return DropdownMenuItem(
                    value: cat,
                    child: Row(
                      children: [
                        Icon(categoryIcons[cat], size: 20, color: const Color(0xFFFF69B4)),
                        const SizedBox(width: 8),
                        Text(cat),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (v) => category = v!,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Batal',
              style: TextStyle(color: Colors.grey.shade600, fontWeight: FontWeight.w600),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF69B4),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            onPressed: () {
              if (nameController.text.isNotEmpty && qtyController.text.isNotEmpty) {
                setState(() {
                  if (item == null) {
                    items.add(ShoppingItem(
                      id: DateTime.now().toString(),
                      name: nameController.text,
                      quantity: int.parse(qtyController.text),
                      category: category,
                    ));
                  } else {
                    items[index!] = ShoppingItem(
                      id: item.id,
                      name: nameController.text,
                      quantity: int.parse(qtyController.text),
                      category: category,
                      isBought: item.isBought,
                    );
                  }
                });
                _saveItems();
                Navigator.pop(context);
              }
            },
            child: const Text('Simpan', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _toggleBought(int index) {
    setState(() => items[index].isBought = !items[index].isBought);
    _saveItems();
  }

  void _deleteItem(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        title: const Row(
          children: [
            Icon(Icons.warning_rounded, color: Color(0xFFFF69B4), size: 28),
            SizedBox(width: 12),
            Text(
              'Hapus Barang',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                color: Color(0xFFFF69B4),
              ),
            ),
          ],
        ),
        content: Text('Yakin ingin menghapus "${items[index].name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Batal', style: TextStyle(color: Colors.grey.shade600)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF1493),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () {
              setState(() => items.removeAt(index));
              _saveItems();
              Navigator.pop(context);
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    int sudah = items.where((i) => i.isBought).length;
    int belum = items.length - sudah;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFF0F5), Color(0xFFFFE4E1)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Custom AppBar
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFFB6C1).withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back_ios_rounded),
                          color: const Color(0xFFFF69B4),
                          onPressed: () => Navigator.pop(context),
                        ),
                        const Expanded(
                          child: Text(
                            'Shopping List',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFFF69B4),
                            ),
                          ),
                        ),
                        const SizedBox(width: 48),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Statistics
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildStatCard('Total', items.length.toString(), Icons.shopping_cart_rounded),
                        _buildStatCard('Dibeli', sudah.toString(), Icons.check_circle_rounded),
                        _buildStatCard('Belum', belum.toString(), Icons.pending_rounded),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Shopping List
              Expanded(
                child: items.isEmpty
                    ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.shopping_cart_outlined,
                        size: 80,
                        color: Colors.grey.shade300,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Belum ada item belanja',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey.shade400,
                        ),
                      ),
                    ],
                  ),
                )
                    : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return _buildShoppingCard(item, index);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addOrEditItemDialog(),
        backgroundColor: const Color(0xFFFF69B4),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          'Tambah',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon) {
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFFFB6C1), Color(0xFFFF69B4)],
          ),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
            children: [
            Icon(icon, color: Colors.white, size: 20),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
          ),
        ),
          ],
        ),
            ],
        ),
    );
  }

  Widget _buildShoppingCard(ShoppingItem item, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: item.isBought
                ? const Color(0xFFFF69B4).withOpacity(0.2)
                : Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: GestureDetector(
          onTap: () => _toggleBought(index),
          child: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: item.isBought
                  ? const LinearGradient(
                colors: [Color(0xFFFF69B4), Color(0xFFFF1493)],
              )
                  : null,
              color: item.isBought ? null : Colors.grey.shade200,
            ),
            child: Icon(
              item.isBought ? Icons.check_rounded : Icons.circle_outlined,
              color: item.isBought ? Colors.white : Colors.grey.shade400,
              size: 28,
            ),
          ),
        ),
        title: Text(
          '${item.name} (${item.quantity}x)',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16,
            fontWeight: FontWeight.w600,
            decoration: item.isBought ? TextDecoration.lineThrough : null,
            color: item.isBought ? Colors.grey : Colors.black87,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Row(
            children: [
              Icon(
                categoryIcons[item.category] ?? Icons.category_rounded,
                size: 14,
                color: Colors.grey.shade500,
              ),
              const SizedBox(width: 4),
              Text(
                item.category,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit_rounded),
              color: const Color(0xFF4FC3F7),
              onPressed: () => _addOrEditItemDialog(item: item, index: index),
            ),
            IconButton(
              icon: const Icon(Icons.delete_rounded),
              color: const Color(0xFFFF1493),
              onPressed: () => _deleteItem(index),
            ),
          ],
        ),
      ),
    );
  }
}