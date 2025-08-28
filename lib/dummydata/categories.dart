import 'package:flutter/material.dart';

class Categories{
  final String name;
  final Color color;
  final int num;

  Categories(this.name, this.color, this.num);
}
List <Categories> category = [
  Categories("Super Admins", Colors.orange.shade100, 5),
  Categories("Agents", Colors.purple.shade100, 3),
  Categories("Admins", Colors.blue.shade100, 10),
  Categories("Schools", Colors.red.shade100, 25),
  Categories("Colleges", Colors.green.shade100, 15),
];