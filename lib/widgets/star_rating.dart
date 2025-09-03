import 'package:flutter/material.dart';

class StarRating extends StatelessWidget {
  final double rating;
  final int reviewCount;
  final int maxStars;

  const StarRating({
    super.key,
    required this.rating,
    required this.reviewCount,
    this.maxStars = 5,
  });

  @override
  Widget build(BuildContext context) {
    List<Widget> stars = [];
    int fullStars = rating.floor();
    bool hasHalfStar = (rating - fullStars) >= 0.5;

    for (int i = 0; i < fullStars; i++) {
      stars.add(const Icon(Icons.star, color: Colors.amber, size: 20));
    }

    if (hasHalfStar) {
      stars.add(const Icon(Icons.star_half, color: Colors.amber, size: 20));
    }

    while (stars.length < maxStars) {
      stars.add(const Icon(Icons.star_border, color: Colors.amber, size: 20));
    }

    stars.add(const SizedBox(width: 6));

    stars.add(
      Text("($reviewCount reviews)", style: const TextStyle(fontSize: 14)),
    );

    return Row(children: stars);
  }
}
