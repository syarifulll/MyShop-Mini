import '../models/product.dart';
import 'package:flutter/material.dart';

final List<Product> products = [
  // Elektronik
  Product("Headphone", Icons.headphones, 350000, "Elektronik"),
  Product("Smartphone", Icons.phone_android, 3500000, "Elektronik"),
  Product("Keyboard", Icons.keyboard, 500000, "Elektronik"),
  Product("Laptop", Icons.laptop, 7500000, "Elektronik"),
  Product("Smartwatch", Icons.watch_later, 1200000, "Elektronik"),
  Product("Speaker", Icons.speaker, 800000, "Elektronik"),

  // Perabotan
  Product("Kursi", Icons.event_seat, 400000, "Perabotan"),
  Product("Meja", Icons.table_bar, 600000, "Perabotan"),
  Product("Lemari", Icons.store, 1500000, "Perabotan"),
  Product("Lampu", Icons.lightbulb, 120000, "Perabotan"),
  Product("Rak Buku", Icons.book, 450000, "Perabotan"),
  Product("Karpet", Icons.layers, 350000, "Perabotan"),

  // Mainan
  Product("Boneka", Icons.child_friendly, 95000, "Mainan"),
  Product("Puzzle", Icons.extension, 70000, "Mainan"),
  Product("Mobil-mobilan", Icons.directions_car, 85000, "Mainan"),
  Product("Lego Set", Icons.build, 250000, "Mainan"),
  Product("Bola", Icons.sports_soccer, 60000, "Mainan"),
  Product("Yoyo", Icons.sports_kabaddi, 40000, "Mainan"),
];
