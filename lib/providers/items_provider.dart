import 'package:flutter/foundation.dart';
import 'package:flutter_edit_lab/models/items.dart';

class ItemProvider extends ChangeNotifier {
  // ข้อมูลตัวอย่างเริ่มต้น
  final List<Item> _items = [
    Item(
      id: '1',
      name: 'Iphone 17 super pro max',
      description: 'Apple A19 super pro',
    ),
    Item(
      id: '2',
      name: 'Hp Victus16 Labtop',
      description: 'Intel Core i11, 64GB RAM',
    ),
    Item(
      id: '3',
      name: 'Macbook super pro',
      description: 'Apple M20 super max pro',
    ),
  ];

  // Getter เพื่อให้ส่วน UI สามารถเข้าถึงข้อมูลได้
  List<Item> get items => _items;

  // เมธอดสำหรับอัปเดตข้อมูลตาม id
  void updateItem(String id, String newName, String newDescription) {
    final itemIndex = _items.indexWhere((item) => item.id == id);
    if (itemIndex >= 0) {
      _items[itemIndex].name = newName;
      _items[itemIndex].description = newDescription;
      notifyListeners(); // แจ้งเตือนวิดเจ็ตที่กำลัง "ฟัง" อยู่ว่ามีการเปลี่ยนแปลง
    }
  }
}