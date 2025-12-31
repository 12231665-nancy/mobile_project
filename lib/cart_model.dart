import 'package:flutter/material.dart';

class CartModel {
  static final ValueNotifier<List<Map<String, dynamic>>> itemsNotifier = ValueNotifier([]);

  static void add(Map<String, dynamic> food) {
    itemsNotifier.value = [...itemsNotifier.value, food];
  }

  static void remove(int index) {
    final newList = [...itemsNotifier.value];
    newList.removeAt(index);
    itemsNotifier.value = newList;
  }

  static void clear() {
    itemsNotifier.value = [];
  }
}
