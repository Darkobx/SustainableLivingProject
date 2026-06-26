import 'package:flutter/material.dart';

/// A green certification or eco-label explained in the guide.
class Certification {
  final String id;
  final String name;
  final String issuer;
  final String category; // Food, Energy, Textile, Forestry, General
  final String description;
  final String whatToLookFor;
  final Color color;

  const Certification({
    required this.id,
    required this.name,
    required this.issuer,
    required this.category,
    required this.description,
    required this.whatToLookFor,
    required this.color,
  });
}
