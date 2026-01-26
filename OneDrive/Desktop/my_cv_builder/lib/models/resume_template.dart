import 'package:flutter/material.dart';

class ResumeTemplate {
  final String id;
  final String name;
  final String description;
  final String thumbnail;
  final Color accentColor;
  final String category;
  final bool isPremium;

  ResumeTemplate({
    required this.id,
    required this.name,
    required this.description,
    required this.thumbnail,
    required this.accentColor,
    required this.category,
    this.isPremium = false,
  });
}